From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 14 Apr 2021 13:51:37 +0000
Message-ID: <116074.rc613266080@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.46d935a4ce9f@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.46d935a4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r613266080
X-GitHub-Login: ajs124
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

I'd really appreciate if people ran all `nginx*` nixos tests when changing the module.
This broke the `nginx-variants` test again, because `tengine` doesn't have `.modules`. I don't use `tengine` and maybe nobody does, but the test still seems useful, because it tests some other nginx variants.
