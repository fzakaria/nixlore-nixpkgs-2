From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 16:25:46 +0000
Message-ID: <209725.rc1064831895@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064268299@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064268299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064831895
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +    DEFAULT_LANG = cfg.config.default-language;
> +    SITE_NAME = cfg.config.site-name;
> +    BASE_URL = "https://${cfg.vhost}";
> +  });
> +in
> +{
> +  options.services.cookbook = {
> +    enable = mkEnableOption (mdDoc "cookbook service");

I just noticed that I marked the previous annotation as resolved before actually pushing the changes, apologies. I have now removed the `with lib` and have explicitly inherited all the keys I need.
