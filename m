From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: allow disabling Pandas
Date: Mon, 08 Nov 2021 00:18:04 +0000
Message-ID: <144917.rc744340489@nixpkgs.nixlore.dev>
In-Reply-To: <144917.patch.ae266c00c06d@nixpkgs.nixlore.dev>
References: <144917@nixpkgs.nixlore.dev> <144917.patch.ae266c00c06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144917#discussion_r744340489
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
> @@ -35,7 +38,7 @@ buildPythonPackage rec {
>      tkinter
>    ] ++
>      # pandas is not supported on i686 or risc-v
> -    lib.optional (!stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;
> +    lib.optional (usePandas && !stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;

This is only for `checkInputs` right. AFAIK, `checkInputs` are only used during build.
