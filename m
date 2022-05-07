From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetalk: pull pending fix for -fno-common toolchains
Date: Sat, 07 May 2022 17:33:05 +0000
Message-ID: <171945.rc867376017@nixpkgs.nixlore.dev>
In-Reply-To: <171945.rc867370692@nixpkgs.nixlore.dev>
References: <171945@nixpkgs.nixlore.dev> <171945.rc867370692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171945#discussion_r867376017
X-GitHub-Login: trofi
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

Good point! Changed commit ID.
