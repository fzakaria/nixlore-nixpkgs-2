From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Wed, 23 Oct 2024 05:00:46 +0000
Message-ID: <208181.rc1811846167@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810657972@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810657972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1811846167
X-GitHub-Login: numinit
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

Thanks, I think there was a reason this was added from the blame and I'll change it back.

Edit: I'm actually not sure. It's in this diff:

https://github.com/NixOS/nixpkgs/commit/7c6d253544bbf35cd5275206589875698edb9772#diff-3517cc8e7468615ccea52f1b8fb62377b14733d2e0a08ae5c7d390650402b57eR149

@fpletz do you think we need this still?
