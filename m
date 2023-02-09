From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Thu, 09 Feb 2023 15:38:39 +0000
Message-ID: <215244.rc1101658846@nixpkgs.nixlore.dev>
In-Reply-To: <215244.rc1099822410@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev> <215244.rc1099822410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#discussion_r1101658846
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
> @@ -1367,15 +1292,15 @@
>      version = "2.5.8";
>    };
>    nokogiri = {
> -    dependencies = ["mini_portile2" "racc"];
> +    dependencies = ["racc"];

This breaks because `bundix` picks the wrong lockfile entry, don't know why it does, though. The script has a workaround for the issue - it removes all other platforms so that only `ruby` is left. This was however broken in the bundler version on stable (https://github.com/rubygems/rubygems/issues/6231), but is fixed in the one on master.
