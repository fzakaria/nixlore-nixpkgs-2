From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libunwind: fix for aarch64 and non-4K pages
Date: Mon, 28 Mar 2022 14:43:19 +0000
Message-ID: <166006.rc836511952@nixpkgs.nixlore.dev>
In-Reply-To: <166006.patch.3be379461154@nixpkgs.nixlore.dev>
References: <166006@nixpkgs.nixlore.dev> <166006.patch.3be379461154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166006#discussion_r836511952
X-GitHub-Login: SuperSandro2000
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
> +    url = "https://github.com/libunwind/libunwind/commit/cf6b9aadd60a85107afe5196251ca2ed198a96d0.patch";
> +    sha256 = "sha256-z3Hpg98D4UMmrE/LC596RFcyxRTvDjD4k7llDPfz1NI=";
> +  });

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/libunwind/libunwind/commit/e85b65cec757ef589f28957d0c6c21c498a03bdf.patch";
      sha256 = "sha256-z3Hpg98D4UMmrE/LC596RFcyxRTvDjD4k7llDPfz1NI=";
    })
  ];
```
Prevent bit rotting and also switched to the merged commit.
