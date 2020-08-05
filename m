From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 17:59:54 +0000
Message-ID: <94746.rc465906087@nixpkgs.nixlore.dev>
In-Reply-To: <94746.rc465897567@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev> <94746.rc465897567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#discussion_r465906087
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19242,6 +19249,7 @@ in
>    firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
>      callPackage = pkgs.newScope {
>        inherit (gnome2) libIDL;
> +      inherit (rustPackages_1_44) cargo rustc;

Idk why I did it that way. I did it the other way now. Seems like a no-op `firefox`. `firefox-esr-78` still gets rebuilt, because of the nss/nspr bump, `firefox-esr-68` shouldn't be touched by this.
