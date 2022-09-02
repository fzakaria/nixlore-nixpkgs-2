From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Fri, 02 Sep 2022 14:25:46 +0000
Message-ID: <188863.rc961741794@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.63c4bd3e07bd@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.63c4bd3e07bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r961741794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
> @@ -0,0 +1,10 @@
> [...]
> +
> +wordpress.overrideAttrs (oldAttrs: {
> +  pname = "wordpress-core";
> +
> +  installPhase = oldAttrs.installPhase + ''
> +    rm -r $out/share/wordpress/wp-content/plugins/*
> +    rm -r $out/share/wordpress/wp-content/themes/*
> +  '';

This works, but I wonder if using `override` and a flag argument is the more sound approach. Then instead of deleting them you could just not install them in the first place.

```
wordpress-core = wordpress.override { installDefaultThemes = false; installDefaultPlugins = false; };
```
