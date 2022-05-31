From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 06:34:36 +0000
Message-ID: <174156.rc885250720@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885125182@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885125182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885250720
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace sunpaper.sh \
> +      --replace '$HOME/sunpaper/images/' "$out/images/"
> +    substituteInPlace sunpaper.sh \
> +      --replace '$HOME/.cache' "$TMPDIR/.sunpapercache"
> +    substituteInPlace sunpaper.sh \
> +      --replace "sunwait" "${sunwait}/bin/sunwait"
> +    substituteInPlace sunpaper.sh \
> +      --replace "setwallpaper" "${wallutils}/bin/setwallpaper"

We could at least only run `substituteInPlace` only once since it accepts the `--replace` flag several times :wink:
