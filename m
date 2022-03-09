From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20201107 -> 20220308
Date: Wed, 09 Mar 2022 13:07:31 +0000
Message-ID: <163439.rc822629300@nixpkgs.nixlore.dev>
In-Reply-To: <163439.patch.30d4974baf97@nixpkgs.nixlore.dev>
References: <163439@nixpkgs.nixlore.dev> <163439.patch.30d4974baf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163439#discussion_r822629300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -14,28 +14,20 @@ assert withGTK -> withGUI;
> [...]
> -    # This is merged and should be present in the next release.
> -    (fetchpatch {
> -      url = "https://github.com/fontforge/fontforge/commit/69e263b2aff29ad22f97f13935cfa97a1eabf207.patch";
> -      sha256 = "06yyf90605aq6ppfiz83mqkdmnaq5418axp9jgsjyjq78b00xb29";
> -    })
> +    # Based on https://salsa.debian.org/fonts-team/fontforge/-/blob/master/debian/patches/0001-add-extra-cmake-install-rules.patch
> +    # and adjusted to apply to 20220308
> +    ./add_extra_install_rules.diff

You can also do something like 
```suggestion
    # Taken from https://salsa.debian.org/fonts-team/fontforge/-/blob/master/debian/patches/0001-add-extra-cmake-install-rules.patch
    (fetchpatch {
      url = "https://salsa.debian.org/fonts-team/fontforge/raw/76bffe6ccf8ab20a0c81476a80a87ad245e2fd1c/debian/patches/0001-add-extra-cmake-install-rules.patch";
      excludes = [
        # Already handled upstream: https://github.com/fontforge/fontforge/commit/f97a2cd7b344ec8fcb9f8bfb908e1b6f36326d20
        "contrib/cidmap/CMakeLists.txt"
      ];
      sha256 = "iQwaGeBHUais979hGVbU2NxKozQSQkpYXjApxPuLI/4=";
    })
```
