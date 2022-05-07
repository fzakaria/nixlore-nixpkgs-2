From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetalk: pull pending fix for -fno-common toolchains
Date: Sat, 07 May 2022 16:35:07 +0000
Message-ID: <171945.rc867370692@nixpkgs.nixlore.dev>
In-Reply-To: <171945.patch.2f653769f8d7@nixpkgs.nixlore.dev>
References: <171945@nixpkgs.nixlore.dev> <171945.patch.2f653769f8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171945#discussion_r867370692
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/freetalk/default.nix b/pkgs/applications/networking/instant-messengers/freetalk/default.nix
> @@ -13,6 +13,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Pull pending patch for -fno-common tuulchain support:
> +    #   https://github.com/GNUFreetalk/freetalk/pull/39
> +    (fetchpatch {
> +      name = "fno-common.patch";
> +      url = "https://github.com/GNUFreetalk/freetalk/commit/bf8c326da21bb3c6bdc015c97ca26cea0e433065.patch";

Looks like upstream did a squash-and-merge, so maybe it would be better to use the mainline commit https://github.com/GNUFreetalk/freetalk/commit/f04d6bc8422be44cdf51b29c9a4310f20a18775a? LGTM otherwise
