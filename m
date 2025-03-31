From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Mon, 31 Mar 2025 06:32:59 +0000
Message-ID: <202025.c2765264139@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2765264139
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error you do @nanophilip on that commit and I've found the proximate cause: we're missing `xorg.libXxf86vm`.
This can be "fixed" with a small modification to the solution suggested by Erin:
```
nix shell nixpkgs#xorg.libXxf86vm nixpkgs#gephi
nix run github:nix-community/nixGL --impure -- gephi
```

_Why_ we're missing this library isn't clear to me, however.
It's present in the `buildInputs` for `jogl`, which is the dependency that this error is thrown from. And although there are suspicious looking changes to the `jogl` and `gluegen` jars in the `gephi` install step: they don't make a difference at least for this commit - the jars are exactly the as the packaged ones.

Without using nixGL I now get the same problem as MMesch, and `LIBGL_ALWAYS_SOFTWARE=1` also doesn't work for me.

```
com.jogamp.opengl.GLException: Profile GL2 is not available on null, but: []
```

The sweethome3d package had a similar problem:
```
com.jogamp.opengl.GLException: Profiles [GL4bc, GL3bc, GL2, GLES1] not available on device null
```

They swapped out `mesa` (used by `jogl`) for `libGL` in #284982
https://discourse.nixos.org/t/force-opengl-version-on-nvidia-or-force-usage-of-mesa-opengl/37436
