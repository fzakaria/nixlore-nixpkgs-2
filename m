From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-mozc: 2.23.2815.102 -> 2.23.4206.102
Date: Thu, 03 Dec 2020 08:43:05 +0000
Message-ID: <105767.rc534933410@nixpkgs.nixlore.dev>
In-Reply-To: <105767.rc534930016@nixpkgs.nixlore.dev>
References: <105767@nixpkgs.nixlore.dev> <105767.rc534930016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105767#discussion_r534933410
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -21,32 +22,22 @@ in clangStdenv.mkDerivation rec {
> [...]
> -      url = "https://salsa.debian.org/debian/mozc/-/raw/master/debian/patches/add_support_new_japanese_era.patch";
> -      sha256 = "1dsiiglrmm8i8shn2hv0j2b8pv6miysjrimj4569h606j4lwmcw2";
> -    })
> -  ];
> -
>    postUnpack = ''
> -    rmdir $sourceRoot/src/third_party/japanese_usage_dictionary/
> +    rm -rf $sourceRoot/src/third_party/japanese_usage_dictionary/

We now fetch submodules that are required in order to build mozc, as such the directory is not empty anymore and rmdir won't do
