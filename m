From: "alexghr" <alexghr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Sat, 25 Jun 2022 09:44:56 +0000
Message-ID: <176066.rc906662090@nixpkgs.nixlore.dev>
In-Reply-To: <176066.rc904910707@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.rc904910707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r906662090
X-GitHub-Login: alexghr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -17,11 +18,17 @@ fetchzip {
> [...]
> +    cp --recursive $out/OTF $out/share/fonts/opentype
> +    cp --recursive $out/TTF $out/share/fonts/truetype
> +
> +    # keep the `share' directory we've just created and the font's LICENSE
> +    # delete everything else
> +    # -mindepth 1 so we don't delete the actual $out dir
> +    # -maxdepth 1 because we're just gonna delete stuff anyway
> +    find $out -mindepth 1 -maxdepth 1 -not -name "share" -not -name "LICENSE.txt" -exec rm -r "{}" \;

Done :)

My intention with the `find` command was to make it work with future zip files that might contain more files and folders than the `OTF` and `TTF` we used, but I do understand the need for keeping things simple. Simple things are simpler to maintain! :ok_hand:
