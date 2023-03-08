From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Wed, 08 Mar 2023 20:23:00 +0000
Message-ID: <219954.rc1129983988@nixpkgs.nixlore.dev>
In-Reply-To: <219954.patch.0645548e9d0c@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev> <219954.patch.0645548e9d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954#discussion_r1129983988
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/update.sh b/pkgs/games/osu-lazer/update.sh
> @@ -15,7 +16,22 @@ fi
> [...]
> +    set -- $pair
> +    nix-prefetch-url "https://github.com/ppy/osu/releases/download/$new_version/$2" | while read -r hash; do
> +      nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash" | while read -r hash; do
> +        sed -Ei.bak '/ *'"$1"' = "sha256-/s@".+"@"'"$hash"'"@' "$bin_file"
> +        rm "$bin_file.bak"
> +      done
> +    done
> +  done

Can we have a separate update script for the `bin` version? Seems kinda messy to keep two different unrelated code in the same file.
