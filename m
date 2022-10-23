From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution-data-server: add darwin support
Date: Sun, 23 Oct 2022 18:40:10 +0000
Message-ID: <196577.rc1002751522@nixpkgs.nixlore.dev>
In-Reply-To: <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
References: <196577@nixpkgs.nixlore.dev> <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196577#discussion_r1002751522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -32,6 +32,7 @@
>  , ninja
>  , libkrb5
>  , openldap
> +, enableOAuth2 ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1 && !webkitgtk_4_1.meta.broken

```suggestion
, enableOAuth2 ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1
```
as discussed on matrix. meta.broken shouldn't really change what features are enabled.
