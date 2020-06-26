From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 26 Jun 2020 06:39:41 +0000
Message-ID: <91518.rc445995598@nixpkgs.nixlore.dev>
In-Reply-To: <91518.rc445889023@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.rc445889023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r445995598
X-GitHub-Login: Valodim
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

Everything can be overridden via the `// args` below, and I do that in a couple of derivations (e.g. `dontBuild = false;` and provide a build phase on some). Did you have another mechanism for that in mind?
