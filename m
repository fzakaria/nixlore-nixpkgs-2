From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Tue, 22 Oct 2024 12:48:18 +0000
Message-ID: <208181.rc1810662275@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.647517783b32@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.647517783b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1810662275
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -261,73 +428,148 @@ in
> [...]
> +
> +        # Ensure that pluginDir is a directory, as it could be a symlink on prior versions.
> +        "r ${pluginDir} - - - - -"
> +        "d ${pluginDir} 0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${mattermostConf.PluginSettings.Directory} 0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${mattermostConf.PluginSettings.ClientDirectory} 0750 ${cfg.user} ${cfg.group} - -"
> +
> +        "L+ ${cfg.dataDir}/fonts - - - - ${cfg.package}/fonts"

I assume `L+` is a linking rule, but want to throw a quick comment here above the `L+` block for ease of reading?
