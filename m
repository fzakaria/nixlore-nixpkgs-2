From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 17:45:08 +0000
Message-ID: <94746.rc465897567@nixpkgs.nixlore.dev>
In-Reply-To: <94746.patch.de38facb6675@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev> <94746.patch.de38facb6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#discussion_r465897567
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19242,6 +19249,7 @@ in
>    firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
>      callPackage = pkgs.newScope {
>        inherit (gnome2) libIDL;
> +      inherit (rustPackages_1_44) cargo rustc;

I am not a huge fan of updating cargo and rustc for all firefox packages. Why not just pull them in for those version of firefox where we need them like we do with `nss`, `nspr`, …?
