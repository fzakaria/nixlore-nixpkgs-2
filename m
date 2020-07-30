From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 30 Jul 2020 04:50:07 +0000
Message-ID: <93584.rc462733964@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc462609297@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc462609297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r462733964
X-GitHub-Login: DavHau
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

The chown command is only for fixing the group permissions for installations prior to this PR.
Those installations will have `nextcloud:nginx` and it will be changed to `nextcloud:nextcloud`. This command is possible as nextcloud user.

Other reasons why I wrote the script like this:
1. We can't just do an unconditional `install -o nextcloud -g nextcloud -d ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps`. Because if the these dirs already exists with wrong group, it will only fix the group for the top level dirs, but not their contents.
1. We also don't want to do an unconditional `chown -R` on every single startup, since this is an expensive operation and might not even work depending on the fs.

As of this script, it will only create the top level dirs if they don't exist and it will only fix the group if the group is wrong.
Should I add more comments in the code?
