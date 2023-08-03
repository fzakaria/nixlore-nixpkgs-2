From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for darwin
Date: Thu, 03 Aug 2023 09:51:02 +0000
Message-ID: <246898.rc1282949939@nixpkgs.nixlore.dev>
In-Reply-To: <246898.patch.7ed803a13605@nixpkgs.nixlore.dev>
References: <246898@nixpkgs.nixlore.dev> <246898.patch.7ed803a13605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246898#discussion_r1282949939
X-GitHub-Login: Scrumplex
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

Using the individual commits instead of the PR should be more reliable long term, even though the PR has already been merged.

```suggestion
  patches = lib.optionals stdenv.isDarwin [
    # https://github.com/PrismLauncher/PrismLauncher/pull/1452
    # These patches allow us to disabled the Sparkle updater and cmake bundling
    # TODO: remove these when updating to 8.0
    (fetchpatch {
      name = "disable-sparkle-when-url-is-empty.patch";
      url = "https://github.com/PrismLauncher/PrismLauncher/commit/48e50401968a72846350c6fbd76cc957b64a6b5a.patch";
      hash = "sha256-IFxp6Sj87ogQcMooV4Ql5/4B+C7oTzEk+4tlMud2OLo=";
    })
    (fetchpatch {
      name = "make-install_bundle-cached.patch";
      url = "https://github.com/PrismLauncher/PrismLauncher/commit/a8498b0dab94d0ab6c9e5cf395e5003db541b749.patch";
      hash = "sha256-ji5GGUnzVut9xFXkynqf9aVR9FO/zsqIbt3P9dexJ2I=";
    })
    (fetchpatch {
      name = "dont-include-sparkle-when-not-enabled.patch";
      url = "https://github.com/PrismLauncher/PrismLauncher/commit/51bfda937d47837ed426150ed6f43a60b4ca0ce1.patch";
      hash = "sha256-7hMgANOg4zRIf3F2AfLXGR3dAEBqVmKm/J5SH0G5oCk=";
    })
    (fetchpatch {
      name = "introduce-internal-updater-variable.patch";
      url = "https://github.com/PrismLauncher/PrismLauncher/commit/b1aa9e584624a0732dd55fc6c459524a8abfe6ba.patch";
      hash = "sha256-mm++EfnBxz7NVtKLMb889mMq8F/OdQmzob8OmlvNlRA=";
    })
  ];
```
