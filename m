From: "jevy" <jevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 07 Jun 2022 10:22:27 +0000
Message-ID: <174156.rc891044295@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885559442@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885559442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r891044295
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

I tried this locally, but if I removed line 28 and 29, it doesn't seem like the sandbox `HOME` variable would be used at runtime right? It would only be set during this build.  

Thanks for your patience working with me @SuperSandro2000. Still trying to get my head around how to do this properly for my first package :D
