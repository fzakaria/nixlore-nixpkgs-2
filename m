From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clippy: fix build
Date: Fri, 31 Dec 2021 22:31:42 +0000
Message-ID: <152211.rc777061495@nixpkgs.nixlore.dev>
In-Reply-To: <152211.patch.48ada62f8cc6@nixpkgs.nixlore.dev>
References: <152211@nixpkgs.nixlore.dev> <152211.patch.48ada62f8cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152211#discussion_r777061495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
> @@ -20,6 +20,10 @@ rustPlatform.buildRustPackage {
>    #   (/private/tmp/nix-build-clippy-1.36.0.drv-0/rustc-1.36.0-src/src/librustc_llvm)
>    doCheck = false;
>  
> +  postBuild = ''
> +    ln -s src/tools/clippy/target target

```suggestion
    export CARGO_TARGET_DIR="$(pwd)/target"
```
