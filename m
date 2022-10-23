From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution-data-server: add darwin support
Date: Sun, 23 Oct 2022 22:13:40 +0000
Message-ID: <196577.rc1002780553@nixpkgs.nixlore.dev>
In-Reply-To: <196577.rc1002751522@nixpkgs.nixlore.dev>
References: <196577@nixpkgs.nixlore.dev> <196577.rc1002751522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196577#discussion_r1002780553
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -32,6 +32,7 @@
>  , ninja
>  , libkrb5
>  , openldap
> +, enableOAuth2 ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1 && !webkitgtk_4_1.meta.broken

This way, `webkitgtk_4_1.meta.platforms` needs to be updated to `platforms.linux`. Is it okay?
