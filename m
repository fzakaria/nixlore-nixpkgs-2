From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Wed, 08 Feb 2023 08:47:57 +0000
Message-ID: <215244.rc1099822410@nixpkgs.nixlore.dev>
In-Reply-To: <215244.patch.fce38d8ec4cb@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev> <215244.patch.fce38d8ec4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#discussion_r1099822410
X-GitHub-Login: Ma27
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

@pdg137 the trick is to manually re-add `mini_portile2` to the `dependencies` section of `nokogiri`. No idea why this happens, but let's be honest: life's too short to debug rubygems issues :upside_down_face:
