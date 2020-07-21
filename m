From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 21 Jul 2020 21:34:39 +0000
Message-ID: <93584.rc458401918@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r458401918
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -488,38 +504,38 @@ in {
> [...]
>            phpEnv = {
>              NEXTCLOUD_CONFIG_DIR = "${cfg.home}/config";
>              PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
>            };
>            settings = mapAttrs (name: mkDefault) {
> -            "listen.owner" = "nginx";
> -            "listen.group" = "nginx";
> +            "listen.owner" = cfg.user;

This isn't what we want. The `user` option should specify the user that the `nextcloud` service runs as, not the user the web server runs as. `"listen.owner"` is intended to be the user the web server is run as.
