From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Tue, 22 Oct 2024 12:57:18 +0000
Message-ID: <208181.rc1810677818@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.647517783b32@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.647517783b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1810677818
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -261,73 +428,148 @@ in
> [...]
> +          [
> +            "r ${cfg.dataDir}/plugins - - - - -"
> +            "d ${cfg.dataDir}/plugins 0750 ${cfg.user} ${cfg.group} - -"
> +          ]
> +        else
> +          # Symlink the plugin tarball directory.
> +          ["L+ ${cfg.dataDir}/plugins - - - - ${mattermostPlugins}"]
> +      );

Is the goal with the top branch to use an empty directory because there's no empty derivation output to link in its place?

What's the behavior if a user first builds with no plugins, so `dataDir/plugins` is ensured as a directory, then adds a plugin and rebuilds? Does the symlink get added inside the folder as if `ln -s` were used, or does the directory get removed and a symlink put in its place? What if there are files in the folder? ("They're deleted" is probably an acceptable answer since this isn't in the _mutable_ state directory.)
