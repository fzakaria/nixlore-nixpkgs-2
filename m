From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 12:12:31 +0000
Message-ID: <174156.rc885559442@nixpkgs.nixlore.dev>
In-Reply-To: <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885559442
X-GitHub-Login: SuperSandro2000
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

That would disable caching. If the directory gets written in the sandbox we should set HOME to a tempdir.
