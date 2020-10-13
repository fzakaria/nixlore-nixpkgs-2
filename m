From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 20:49:07 +0000
Message-ID: <96910.rc504249596@nixpkgs.nixlore.dev>
In-Reply-To: <96910.rc504111170@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev> <96910.rc504111170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#discussion_r504249596
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
> @@ -0,0 +1,12 @@
> +{ stdenv, wordpress }:
> +
> +with stdenv.lib;

You mean the whole file? Wordpress ships with some themes (twentytwenty currently I think, maybe also twentynineteen and twentyeightteen) and plugins (akismet, hello dolly) and these can't be removed or updated if there isn't a new wordpress version released yet. So by removing them you can independently remove or update them using the plugins and themes attribute and therefore also limit the amount of potentially vulnerable code.
