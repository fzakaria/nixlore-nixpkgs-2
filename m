From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution-data-server: add darwin support
Date: Sat, 22 Oct 2022 12:17:47 +0000
Message-ID: <196577.rc1002456033@nixpkgs.nixlore.dev>
In-Reply-To: <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
References: <196577@nixpkgs.nixlore.dev> <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196577#discussion_r1002456033
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -32,6 +32,7 @@
>  , ninja
>  , libkrb5
>  , openldap
> +, enableOAuth2 ? !webkitgtk_4_1.meta.broken

This should probably also check the package with `lib.meta.availableOn`.

I sorta feel that there should be an `availableOn` equivalent that takes into account `broken`, but the fact that there isn't suggests that people consider it undesirable for packages to be sniffing `broken` :shrug:
