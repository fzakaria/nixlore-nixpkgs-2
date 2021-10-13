From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 11:56:37 +0000
Message-ID: <135966.rc727983382@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc726457361@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc726457361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r727983382
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,4 +1,9 @@
> -{ lib, stdenv, fetchurl, nixosTests }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, nixosTests
> +, withDefaultPluginsAndThemes ? true

I'd go for disabling all of these by default and packaging them separately with the options defaulting to the packaged plugins/themes.
This way we don't have to package **all** packages and plugins while still maintaining the ability to update them separately and having users disable them by doing `plugins = []`
