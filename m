From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Mon, 11 Oct 2021 16:00:19 +0000
Message-ID: <135966.rc726259696@nixpkgs.nixlore.dev>
In-Reply-To: <135966@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r726259696
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
> @@ -0,0 +1,10 @@
> [...]
> +wordpress.overrideAttrs (oldAttrs: {
> +  pname = "wordpress-core";
> +
> +  installPhase = oldAttrs.installPhase + ''
> +    rm -r $out/share/wordpress/wp-content/plugins/*
> +    rm -r $out/share/wordpress/wp-content/themes/*
> +  '';
> +})

I think this should be an argument on the default package, that can then be toggled from the module.
