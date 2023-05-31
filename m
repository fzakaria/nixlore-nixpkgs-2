From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Wed, 31 May 2023 13:21:30 +0000
Message-ID: <233305.rc1211710799@nixpkgs.nixlore.dev>
In-Reply-To: <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev> <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#discussion_r1211710799
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -1,233 +1,56 @@
> [...]
> -    sed -i "$FONTCONFIG_FILE" \
> -      -e "s,<dir>fonts</dir>,<dir>$MB_IN_STORE/fonts</dir>,"
> -
> -    mkdir -p $out/bin
> -
> -    makeWrapper "$MB_IN_STORE/mullvadbrowser" "$out/bin/mullvad-browser" \
> -      --prefix LD_LIBRARY_PATH : "$libPath" \
> -      --set FONTCONFIG_FILE "$FONTCONFIG_FILE" \

If we don't set `FONTCONFIG_FILE` system fonts will leak.
This is also done in the `start-mullvad-browser` script (in the distributed archive at least).

Font fingerprints can be checked on https://browserleaks.com/fonts. They should be the same as the distributed archive / the current `mullvad-browser` package.
