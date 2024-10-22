From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Tue, 22 Oct 2024 12:45:32 +0000
Message-ID: <208181.rc1810657972@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.647517783b32@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.647517783b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1810657972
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

This is a bit cleaner, but if someone _did_ reconfigure `cfg.user` from the default, this isn't functionally identical. Do we just not expect anyone to have used `cfg.users` &mdash; in which case, why is it even an option &mdash; or is this more correct than the previous behavior?
