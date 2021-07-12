From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 11:49:42 +0000
Message-ID: <129503.rc667861639@nixpkgs.nixlore.dev>
In-Reply-To: <129503.patch.e8f1886e387d@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev> <129503.patch.e8f1886e387d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#discussion_r667861639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -91,13 +93,17 @@ let
>              else "/bin";
>  
>    # 78 ESR won't build with rustc 1.47
> -  inherit (if lib.versionAtLeast ffversion "82" then rustPackages else rustPackages_1_45)
> +  inherit (if lib.versionAtLeast ffversion "82" then rustPackages_1_51 else rustPackages_1_45)

Please add a comment how to discover the rust version Mozilla uses for their stable firefox builds.
