From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: import addons from kodi repositories
Date: Sun, 07 Mar 2021 21:38:13 +0000
Message-ID: <115355.rc589092040@nixpkgs.nixlore.dev>
In-Reply-To: <115355.rc589079998@nixpkgs.nixlore.dev>
References: <115355@nixpkgs.nixlore.dev> <115355.rc589079998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115355#discussion_r589092040
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/plugins.nix b/pkgs/applications/video/kodi/plugins.nix
> @@ -556,4 +556,107 @@ let self = rec {
> [...]
>    };
> -}; in self
> +
> +  # an example of a plugin that won't work when packaged with nix
> +  # because other packages will modify this package at runtime...
> +  skin-arctic-zephyr-mod = mkKodiPlugin rec {
> +    plugin = "skin-artic-zephyr-mod";
> +    namespace = "skin.arctic.zephyr.mod";

I agree, we should be doing that. Unfortunately not all addons are named according to this yet... but we can fix that.
