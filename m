From: "jevy" <jevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Fri, 03 Jun 2022 11:00:59 +0000
Message-ID: <174156.rc888842668@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885559442@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885559442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r888842668
X-GitHub-Login: jevy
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

@SuperSandro2000 - Solid callout, thank you. I updated it to have the cache in the nix store but then I realized that's immutable. I'm trying to figure out best practices for a temp dir and I guess `$TMPDIR` isn't it. Do you have a line that would work here?
