From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Wed, 29 Jul 2020 21:47:55 +0000
Message-ID: <93584.rc462609297@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r462609297
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -468,10 +458,18 @@ in {
> [...]
> -            chown -R nextcloud:nginx ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps
> +            # create nextcloud directories.
> +            # if the directories exist already with wrong permissions, we fix that
> +            for dir in ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps; do
> +              if [ ! -e $dir ]; then
> +                install -o nextcloud -g nextcloud -d $dir
> +              elif [ $(stat -c "%G" $dir) != "nextcloud" ]; then
> +                chown -R nextcloud:nextcloud $dir

This script is run as `nextcloud` so this `chown` doesn't make sense to me. The code this script replaces also had that, though... can someone explain this to me?
