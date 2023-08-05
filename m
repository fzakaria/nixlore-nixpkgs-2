From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Sat, 05 Aug 2023 00:18:51 +0000
Message-ID: <245641.rc1284921826@nixpkgs.nixlore.dev>
In-Reply-To: <245641.rc1284875717@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev> <245641.rc1284875717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#discussion_r1284921826
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -27,6 +32,15 @@ let
> [...]
> +          libcxx = pkgs.llvmPackages.libcxx;
> +          extraPackages = [
> +            pkgs.llvmPackages.libcxxabi
> +            (pkgs.llvmPackages_15.compiler-rt.override {
> +              inherit (pkgs.llvmPackages) libcxxabi;
> +            })
> +          ];
>          }

How’s the current push look like with the alias (`swiftLlvmPackages`)? I can still rework it to use a function, but it’s only going to be used right away, so it seems like it would add a limited amount of clarity.
