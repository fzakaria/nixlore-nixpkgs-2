From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Mon, 11 Oct 2021 17:49:24 +0000
Message-ID: <135966.rc726457361@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r726457361
X-GitHub-Login: mweinelt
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

Maybe like so? 

```suggestion
, withDefaultThemes ? true
, withDefaultPlugins ? true
```
