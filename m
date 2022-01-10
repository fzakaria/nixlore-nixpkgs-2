From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Mon, 10 Jan 2022 12:14:21 +0000
Message-ID: <152518.rc781139726@nixpkgs.nixlore.dev>
In-Reply-To: <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781139726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +, glibcLocales  # necessary to pass locale-related GnuCash tests
> +, wrapGAppsHook # nix sugar for Gnome apps
> +
> +, makeWrapper   # used to wrap gnucash with Gnome sugar and the cli utils which need Perl
> +
> +, cmake         # tell nix to use cmake rather than make
> +
> +  # GnuCash requirements

```suggestion
{ lib
, fetchurl
, stdenv 
, glibcLocales
, wrapGAppsHook
, makeWrapper
, cmake
```

Everyone knows what eg wrapGAppsHook is doing and using the cmake build system also does not require a comment. Also the comments are way more useful at the places where the input is actually used because inputs are just a list of everything used and order does not matter for nix.
