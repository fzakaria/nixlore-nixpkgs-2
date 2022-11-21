From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:29:32 +0000
Message-ID: <201562.rc1028488861@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028279931@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028279931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028488861
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,79 @@
> +{ pkgs }:
> +
> +with pkgs;
> +let
> +  buildStdenv = overrideCC stdenv llvmPackages.clangUseLLVM;
> +  opensslArchive =
> +    let
> +      # https://github.com/osquery/osquery/blob/master/libraries/cmake/formula/openssl/CMakeLists.txt#L3-L4

Fixed in 154c57bfd89.

I've opted to use commit `877d5e69ab97e15800b5c5128b3de2cf6f322942` as it is the one tagged with `5.5.1` as shown by `git rev-parse`.

When we go to update the package, I guess we replace the commit with the tag or the revision the tag currently points at and double check the necessity of the build inputs and validity of these comments
