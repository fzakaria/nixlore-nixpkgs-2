From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Mon, 11 Oct 2021 21:08:20 +0000
Message-ID: <135966.rc726568904@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc726457361@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc726457361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r726568904
X-GitHub-Login: mohe2015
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

In general a good idea but the main reason I added that option is that the nix wordpress is immutable and therefore bundled plugins and themes can't be updated independently of wordpress. As upstream doesn't provide updates of wordpress when a bundled plugin/theme is updated and we can't use the built-in autoupdater this creates a problem. I couldn't imagine a usecase where you would need to do this separately so I don't think the (minimal) higher complexity is worth it. It would make for a nicer name though but (almost) everybody would need to override two options then.

Edit: if this would be a new package I would probably have enabled this by default.
