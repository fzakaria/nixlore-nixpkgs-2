From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 12:16:22 +0000
Message-ID: <174156.rc885562850@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885125182@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885125182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885562850
X-GitHub-Login: ckiee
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

Well, this will be fine either way then so I guess we can leave it as is.

(it'd be nice if `substituteInPlace` had an option to fail if it can't find a string..)
