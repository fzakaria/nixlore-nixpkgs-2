From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fmtoy: Update, init split-off projects
Date: Sun, 03 Dec 2023 19:31:36 +0000
Message-ID: <246771.rc1413192795@nixpkgs.nixlore.dev>
In-Reply-To: <246771.rc1413179712@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev> <246771.rc1413179712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771#discussion_r1413192795
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfmvoice/package.nix b/pkgs/by-name/li/libfmvoice/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    for prog in $(grep 'PROGS=' Makefile | cut -d'=' -f2); do
> +      install -Dm755 $prog $out/bin/$prog
> +    done

Different priorities I suppose. I feel like complaining about it here isn't a nice practice either…
