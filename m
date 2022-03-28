From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libunwind: fix for aarch64 and non-4K pages
Date: Mon, 28 Mar 2022 00:11:48 +0000
Message-ID: <166006.rc835984490@nixpkgs.nixlore.dev>
In-Reply-To: <166006.patch.3be379461154@nixpkgs.nixlore.dev>
References: <166006@nixpkgs.nixlore.dev> <166006.patch.3be379461154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166006#discussion_r835984490
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-SmrsZmmR+0XQiJxErt6K1usQgHHDVU/N/2cfnJR5SXY=";
>    };
>  
> +  # Fix for aarch64 and non-4K pages. Remove once upgraded past 1.6.2.
> +  patches = lib.optional stdenv.isAarch64 (fetchpatch {
> +    url = "https://github.com/libunwind/libunwind/pull/330.patch";

this is not a reproducible url. someone could push to the pull request and change it

go to the latest commit in the pull and add `.patch` to the end
