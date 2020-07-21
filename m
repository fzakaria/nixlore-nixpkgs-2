From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 21 Jul 2020 21:37:03 +0000
Message-ID: <93584.rc458403119@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r458403119
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -468,11 +486,9 @@ in {
>            script = ''
>              chmod og+x ${cfg.home}
>              ln -sf ${cfg.package}/apps ${cfg.home}/
> -            mkdir -p ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps
> +            install -o ${cfg.user} -g ${group} -d ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps

This script really shouldn't even be run as `root`, so if there are any changes here maybe it should be to fix that...
