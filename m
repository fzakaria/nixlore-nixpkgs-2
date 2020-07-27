From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Mon, 27 Jul 2020 12:21:08 +0000
Message-ID: <93584.rc460850040@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r460850040
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -502,136 +501,131 @@ in {
> [...]
>              NEXTCLOUD_CONFIG_DIR = "${cfg.home}/config";
>              PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
>            };
>            settings = mapAttrs (name: mkDefault) {
> -            "listen.owner" = "nginx";
> -            "listen.group" = "nginx";
> +            "listen.owner" = config.services.nginx.user;
> +            "listen.group" = config.users.users.${config.services.nginx.user}.group;

```suggestion
            "listen.group" = config.services.nginx.group;
```
