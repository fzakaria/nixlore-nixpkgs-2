From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Thu, 18 Jul 2024 16:31:30 +0000
Message-ID: <198613.rc1683168731@nixpkgs.nixlore.dev>
In-Reply-To: <198613.rc1683144878@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.rc1683144878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1683168731
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    cd tools
> +    patchShebangs .
> +    cmake ../cmake
> +    make -j 8
> +
> +    runHook postBuild
> +  '';

This is directly from the [instructions for building from source in the Verovio docs](https://book.verovio.org/installing-or-building-from-sources/command-line.html), with an extra `patchShebangs` thrown in to patch the tools.

I just confirmed that the build still fails without that `patchShebangs`.
