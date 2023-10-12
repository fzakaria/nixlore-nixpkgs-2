From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 03:20:43 +0000
Message-ID: <259636.rc1356012475@nixpkgs.nixlore.dev>
In-Reply-To: <259636.patch.92409f5c22f9@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev> <259636.patch.92409f5c22f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#discussion_r1356012475
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -44,6 +54,20 @@ mkDerivation rec {
> [...]
> +        set -o errexit
> +        latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
> +        version="$(echo "$latestLinux" | yq -r .version)"
> +        filename="$(echo "$latestLinux" | yq -r '.files[] | .url | select(. | endswith(".AppImage"))')"
> +        update-source-version beeper "$version" "" "https://download.todesktop.com/2003241lzgn20jd/$filename" --source-key=src.src
> +      '';
> +    });
> +  };

Really clean. Thanks for introducing this to me! I haven't been the best at keeping up on a lot of this so I appreciate you contributing the `updateScript` so I could learn about it. Ill have to give it a try for the other package I maintain.
