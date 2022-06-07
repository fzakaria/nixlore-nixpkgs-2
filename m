From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 15:02:05 +0000
Message-ID: <176694.rc891349525@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891349525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -105,6 +106,24 @@ in stdenv.mkDerivation rec {
> [...]
> +    python ./x.py --stage=0 install library/std
> +    mkdir -v $out/bin
> +    cp ${rustPlatform.rust.rustc}/bin/* $out/bin
> +    ln -s ${rustPlatform.rust.rustc}/lib/rustlib/${rust.toRustTargetSpec stdenv.hostPlatform} $out/lib/rustlib/
> +    ln -s ${rustPlatform.rust.rustc.doc} $doc
> +    ln -s ${rustPlatform.rust.rustc.man} $man
> +  '' else null;
> +

```suggestion
  # postInstall won't be called
  installPhase = if fastCross then ''
    python x.py --stage=0 install library/std
    mkdir -v $out/bin
    cp ${rustPlatform.rust.rustc}/bin/* $out/bin
    ln -s ${rustPlatform.rust.rustc}/lib/rustlib/${rust.toRustTargetSpec stdenv.hostPlatform} $out/lib/rustlib/
    ln -s ${rustPlatform.rust.rustc.doc} $doc
    ln -s ${rustPlatform.rust.rustc.man} $man
  '';
```
please explain why we do not want to call postInstall. This looks more like an oversight right now but I am sure there is a good reason. Also is there an option like doPostInstall? If so please use that.

Can we use lndir from xorg here?
