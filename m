From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Sat, 11 Jun 2022 13:09:02 +0000
Message-ID: <174156.rc895024837@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885559442@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885559442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r895024837
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    wallutils
> +    sunwait
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace sunpaper.sh \
> +      --replace '$HOME/sunpaper/images/' "$out/images/" \
> +      --replace '$HOME/.cache' "$TMPDIR/.sunpapercache" \

`$HOME/.cache` is mostly right XDG-wise[^0] so it'd make sense to leave it as-is when not in the build?

[^0]: It's supposed to be possible to override it with an environment variable too
