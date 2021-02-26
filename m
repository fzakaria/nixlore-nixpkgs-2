From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-appindicator: Make multi output
Date: Fri, 26 Feb 2021 17:23:25 +0000
Message-ID: <114483.rc583796702@nixpkgs.nixlore.dev>
In-Reply-To: <114483.rc583794356@nixpkgs.nixlore.dev>
References: <114483@nixpkgs.nixlore.dev> <114483.rc583794356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114483#discussion_r583796702
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -26,12 +26,16 @@ stdenv.mkDerivation rec {
> [...]
> +      libdbusmenu-gtk2
> +      gtk2
> +    ]
> +    ++ lib.lists.optionals (gtkVersion == "3") [
> +      libayatana-indicator-gtk3
> +      libdbusmenu-gtk3
> +      gtk3
> +    ];

Hm.. I could at least build the packages I depend on without propagating.
The problem with propagating is that there is no distinction between run time an build time dependencies so the gtk `-dev` output ends up in the run time closure.
