From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 26 Jun 2020 11:40:01 +0000
Message-ID: <91518.rc446131978@nixpkgs.nixlore.dev>
In-Reply-To: <91518.rc445889023@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.rc445889023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r446131978
X-GitHub-Login: jtojnar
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

Right, but this is inconsistent with other builders so people might be confusing when e.g. patches do not work. It fits more in with trivial builders. Perhaps it should be named `installFontFiles` and be part of trivial builders.
