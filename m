From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Tue, 12 Sep 2023 20:27:07 +0000
Message-ID: <253711.c1716380171@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1716380171
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Now, I don't see the CI error message on macOS anymore... But I guess I'll have to exclude it via meta.platforms.
> ```
> 
> It was complaining about missing `libfuse`

Not sure what I can do to fix that. I already depend on fusepy, which normally should depend on libfuse. It contains this comment:

```nix
  # On macOS, users are expected to install macFUSE. This means fusepy should
  # be able to find libfuse in /usr/local/lib.
  patchPhase = lib.optionalString (!stdenv.isDarwin) ''
    substituteInPlace fuse.py --replace \
      "find_library('fuse')" "'${pkgs.fuse}/lib/libfuse.so'"
  '';
```

It doesn't seem to depend on libfuse, which seems like a configuration error to me.

Others, like tools/filesystems/{fuseiso,squashfuse} depend on fuse, I guess I can try that.

Edit: My bad, fusepy has pkgs.fuse, I wasn't expecting that because review always commented about not using pkgs like that.
