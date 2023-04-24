From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: fix build on darwin
Date: Mon, 24 Apr 2023 12:53:12 +0000
Message-ID: <227939.rc1175240574@nixpkgs.nixlore.dev>
In-Reply-To: <227939.rc1175213973@nixpkgs.nixlore.dev>
References: <227939@nixpkgs.nixlore.dev> <227939.rc1175213973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227939#discussion_r1175240574
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -18,7 +18,19 @@ stdenv.mkDerivation rec {
> [...]
> +    # Variable name is different in this makefile
> +    substituteInPlace applications/bed/sort-bed/src/Makefile.darwin \
> +      --replace "DIST_DIR" "BINDIR"
> +
> +    # `mkdir -p $BINDIR` is missing
> +    substituteInPlace applications/bed/sort-bed/src/Makefile.darwin \
> +      --replace 'mkdir -p ''${OBJ_DIR}' 'mkdir -p ''${OBJ_DIR} ''${BINDIR}'
> +

I think that `preBuild` is the correct phase to use, as this process is necessary before to the actual build.
