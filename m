From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for darwin
Date: Thu, 03 Aug 2023 16:56:38 +0000
Message-ID: <246898.rc1283478213@nixpkgs.nixlore.dev>
In-Reply-To: <246898.rc1282949939@nixpkgs.nixlore.dev>
References: <246898@nixpkgs.nixlore.dev> <246898.rc1282949939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246898#discussion_r1283478213
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -34,23 +41,36 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = lib.optional stdenv.isDarwin (fetchpatch {
> +    # cherry picked commits that have been merged upstream. allows us to disable the sparkle updater
> +    # and fixup_bundle during builds, which will cause failures otherwise
> +    # TODO: remove this when updating to 8.0
> +    name = "toggle-sparkle-and-bundling.patch";
> +    url = "https://patch-diff.githubusercontent.com/raw/PrismLauncher/PrismLauncher/pull/1452.patch";
> +    hash = "sha256-A79dTXOnDK44curiUgrPRrMzbdH/PzTX3VSqJd6V7Go=";
> +  });

good idea! just updated it :)
