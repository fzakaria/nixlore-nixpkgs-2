From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-appindicator: Make multi output
Date: Fri, 26 Feb 2021 17:19:29 +0000
Message-ID: <114483.rc583794356@nixpkgs.nixlore.dev>
In-Reply-To: <114483.patch.33f54b0ecaa1@nixpkgs.nixlore.dev>
References: <114483@nixpkgs.nixlore.dev> <114483.patch.33f54b0ecaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114483#discussion_r583794356
X-GitHub-Login: worldofpeace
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

we have these in Requires so we still need to propagate them `Requires: dbusmenu-glib-0.4 gtk+-3.0`. I'm not sure this is the solution we should take. Changes like this are basically everywhere
