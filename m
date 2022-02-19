From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Sat, 19 Feb 2022 00:04:06 +0000
Message-ID: <160192.rc810408817@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807445093@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r810408817
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';
> +
> +  buildInputs = [ jq peco ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontPatchShebangs = true;

Here is the output for the build without the dontPatchShebangs = true;
```
nixpkgs [oil●] % nix-build -A oil-buku
--------------------------------------------------------
these derivations will be built:
  /nix/store/1ywk9rrcff40spxxj0mppj8jm6wm3s4h-oil-buku-0.3.2.drv
building '/nix/store/1ywk9rrcff40spxxj0mppj8jm6wm3s4h-oil-buku-0.3.2.drv'...
unpacking sources
unpacking source archive /nix/store/cf35a2jmlcmyzhb2ikkrldszjldhcz85-source
source root is source
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2
strip is /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2/lib  /nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2/bin
patching script interpreter paths in /nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2
/nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2/bin/.oil-wrapped: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
/nix/store/lf8jkld6szj7afs31dha5ckqzc5qm326-oil-buku-0.3.2/lib/json-to-line.jq: unsupported interpreter directive "#!/usr/bin/env -S jq -fr" (set dontPatchShebangs=1 and handle shebang patching yourself)
builder for '/nix/store/1ywk9rrcff40spxxj0mppj8jm6wm3s4h-oil-buku-0.3.2.drv' failed with exit code 1
error: build of '/nix/store/1ywk9rrcff40spxxj0mppj8jm6wm3s4h-oil-buku-0.3.2.drv' failed
```
