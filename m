From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Sat, 22 May 2021 21:15:36 +0000
Message-ID: <124042.rc637451590@nixpkgs.nixlore.dev>
In-Reply-To: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637451590
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    python3
> +    fontforge
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/share/fonts
> +    find ${toString patchFont}/share/fonts/**/*.ttf -exec python font-patcher ${glyphFlags} -o $out/share/fonts/ {} \;

The modern format otf is also supported.
