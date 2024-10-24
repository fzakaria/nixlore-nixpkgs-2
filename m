From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Thu, 24 Oct 2024 03:24:46 +0000
Message-ID: <208181.rc1814184571@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810657972@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810657972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1814184571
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

I think I figured it out. The secret is to use `uid = mkIf (cfg.user == "mattermost") config.ids.uids.mattermost;` since then we auto-assign a UID if and only if the username is nonstandard. Same with gid. Without this, my tests with a nonstandard username failed because there was no user created.
