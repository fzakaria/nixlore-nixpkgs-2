From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Thu, 25 Jun 2020 23:17:44 +0000
Message-ID: <91518.rc445889023@nixpkgs.nixlore.dev>
In-Reply-To: <91518.patch.cbc79c668a7c@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.patch.cbc79c668a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r445889023
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont.nix b/pkgs/build-support/mkfont.nix
> @@ -0,0 +1,60 @@
> [...]
> +args:
> +
> +let
> +  noUnpackFonts = lib.hasAttr "noUnpackFonts" args && args.noUnpackFonts;
> +  hasMultipleSources = lib.hasAttr "srcs" args;
> +in
> +stdenvNoCC.mkDerivation ({
> +  dontPatch = true;

Wouldn’t it make sense to instead provide defaults that can be overridden here?
