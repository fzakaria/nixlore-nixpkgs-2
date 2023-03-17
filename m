From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Fri, 17 Mar 2023 10:07:24 +0000
Message-ID: <218020.rc1140032978@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131773887@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131773887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1140032978
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,38 @@ in
> [...]
> +          extraConfig = ''
> +            default_type "image";
> +          '' + nginxCommonHeaders;
> +        };
> +
> +        locations."^~ ${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
> +          alias = "${cfg.package.data}/public/";
> +          tryFiles = "$uri =404";

Your comments helped improve PR. I didn't take into account possible changes to the defaults when I created the PR.
