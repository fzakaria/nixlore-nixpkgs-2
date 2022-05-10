From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use mktemp instead of TMPDIR
Date: Tue, 10 May 2022 11:06:45 +0000
Message-ID: <171685.rc869107596@nixpkgs.nixlore.dev>
In-Reply-To: <171685.patch.91e4fa278e30@nixpkgs.nixlore.dev>
References: <171685@nixpkgs.nixlore.dev> <171685.patch.91e4fa278e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171685#discussion_r869107596
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -338,9 +338,10 @@ stdenv.mkDerivation ({
>      echo "Build with ${ghc}."
>      ${optionalString (isLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
>  
> -    setupPackageConfDir="$TMPDIR/setup-package.conf.d"
> +    builddir="$(mktemp -d)"

Can we set a meaningful template here (e.g. mentioning nix, `pname`,..?)
