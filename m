From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Wed, 23 Oct 2024 05:08:38 +0000
Message-ID: <208181.rc1811859320@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1810677818@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1810677818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1811859320
X-GitHub-Login: numinit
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

The directory gets removed because that's what `L+` does.

Edit: added a comment
