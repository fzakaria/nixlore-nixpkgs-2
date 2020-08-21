From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Fri, 21 Aug 2020 13:42:42 +0000
Message-ID: <95797.c678297367@nixpkgs.nixlore.dev>
In-Reply-To: <95797@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#issuecomment-678297367
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how well the Windows support works, or even if it works natively. But you can select it as a cross-compilation target when building derivations and some things do compile. Be ready to hit some unsupported packages

Assuming a local checkout in `~/devel/nixpkgs/`, you could target i686 Windows for a cross-compilation like so:

```sh
nix-build ~/devel/nixpkgs --arg crossSystem '(import ~/devel/nixpkgs {}).lib.systems.examples.mingw32' -A [package-name]
```

Gave this a shot as-is, but i didn't manage to get all dependencies to compile (hivelytracker -> SDL_ttf -> freetype static linking failure). Can't hurt to keep this in mind though.

(`littlepgtracker` for example gets quite far, but the Windows-specific part of the build seems to have gone unmaintained over the years so it fails on moved/missing files and instantiation of not fully implemented abstract classes.)
