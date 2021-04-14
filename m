From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 14 Apr 2021 15:43:09 +0000
Message-ID: <116074.rc613364160@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc613266080@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc613266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r613364160
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -397,13 +397,27 @@ in
>          default = pkgs.nginxStable;
>          defaultText = "pkgs.nginxStable";
>          type = types.package;
> +        apply = p: p.override {
> +          modules = p.modules ++ cfg.additionalModules;

Fixed in #119427.
