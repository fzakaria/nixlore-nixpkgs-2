From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 01 Oct 2022 19:02:08 +0000
Message-ID: <192285.rc985133559@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982786506@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982786506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r985133559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # (Losslessly) optimise compression of image artifacts
> +    find dist -type f -name '*.jpg' -execdir ${jpegoptim}/bin/jpegoptim -w$NIX_BUILD_CORES {} \;
> +    find dist -type f -name '*.png' -execdir ${oxipng}/bin/oxipng -o max -t $NIX_BUILD_CORES {} \;
> +    find dist -type f -name '*.svg' -execdir ${nodePackages.svgo}/bin/svgo {} \;

thats not very long. I was just afraid that this might take 30 minutes because there are to many files or so.
