From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sun, 23 Apr 2023 15:09:14 +0000
Message-ID: <202347.rc1174597502@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1174597502
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -204,98 +203,42 @@ in rec {
> [...]
> +      echo "file tools ${build}/on-server/bootstrap-tools.nar.xz" >> $out/nix-support/hydra-build-products
>      '';
>    };
>  
>    bootstrapLlvmVersion = llvmPackages.llvm.version;
>  
>    bootstrapFiles = {
> -    sh      = "${build}/on-server/sh";

```
nix-repl> :p legacyPackages.x86_64-darwin.freshBootstrapTools.test-pkgs.CoinMP
error: attribute 'sh' missing

       at /nix/store/8ycgcgzaskmw3wcw0kn7v0v1ggwnvbzz-source/pkgs/stdenv/darwin/default.nix:72:15:

           71|     name = "bootstrap-tools";
           72|     builder = bootstrapFiles.sh; # Not a filename! Attribute 'sh' on bootstrapFiles
             |               ^
           73|     args = if localSystem.isAarch64 then [ ./unpack-bootstrap-tools-aarch64.sh ] else [ ./unpack-bootstrap-tools.sh ];
«derivation
```
