From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:31:17 +0000
Message-ID: <201562.rc1253286894@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1055009846@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1055009846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253286894
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      # https://github.com/osquery/osquery/blob/877d5e69ab97e15800b5c5128b3de2cf6f322942/libraries/cmake/formula/openssl/CMakeLists.txt#L3-L4.
> +      version = "1.1.1q";
> +      sha256 = "d7939ce614029cdff0b6c20f0e2e5703158a489a72b2507b8bd51bf8c8fd10ca";
> +    in
> +    fetchurl {
> +      inherit sha256;
> +      url = "https://www.openssl.org/source/openssl-${version}.tar.gz";
> +    };

The osquery makefile seems to need the source of openssl and not the library itself. Do you mean we should get the source from `pkgs.openssl_1_1.src` instead of downloading an openssl archive?
