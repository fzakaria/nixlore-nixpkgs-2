From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Thu, 24 Oct 2024 14:58:13 +0000
Message-ID: <208181.rc1815173164@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810657972@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810657972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1815173164
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -261,73 +428,148 @@ in
> [...]
> -          group = cfg.group;
> -          uid = config.ids.uids.mattermost;
> -          home = cfg.statePath;
> -        };
> +      users.users.${cfg.user} = {
> +        group = cfg.group;
> +        uid = config.ids.uids.mattermost;
> +        home = cfg.dataDir;

I don't know how many NixOS Mattermost deployments there are or how many of them are changing the user, but suppose someone was running it as their own personal user. With the previous behavior, no user configuration is done. With the current behavior, this would cause a conflict on `group` and `home` requiring `mkForce` or similar.

Maybe there needs to be a release notes item to the effect of "if you run mattermost with a nonstandard user, you should watch out/review the changes"? I still have no idea whether we're breaking anyone with this or just fixing a potential bug.
