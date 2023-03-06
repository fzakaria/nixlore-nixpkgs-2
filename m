From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 06 Mar 2023 01:14:03 +0000
Message-ID: <218020.rc1125776470@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1125448876@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1125448876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1125776470
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,41 @@ in
> [...]
> +            default_type "image";
> +            ${nginxCommonHeaders}
> +          '';
> +        };
> +
> +        locations."${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
> +          alias = "${cfg.package.data}/public/";
> +          tryFiles = "$uri =404";

Just to clarify: Those are the paths as outlined in https://docs.gitea.io/en-us/reverse-proxies/#nginx-and-serve-static-resources-directly (implemented 2019)

Gitea can serve static files just as well, obviously (as most users do).

Funnily enough, neither the official https://gitea.com nor https://codeberg.org seem to use `STATIC_URL_PREFIX`.
No idea if it actually matters all that much /shrug
