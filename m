From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Thu, 10 Sep 2020 13:04:10 +0000
Message-ID: <97465.rc486318549@nixpkgs.nixlore.dev>
In-Reply-To: <97465.rc486278554@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.rc486278554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r486318549
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -10,9 +22,9 @@ stdenv.mkDerivation rec {
>      sha256 = "153inyvvnl17hq1w3nsa783havznaykdam2yrj775bmi2wg6fvwn";
>    };
>  
> -  nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
> +  nativeBuildInputs = [ buildPackages.asciidoc buildPackages.asciidoctor makeWrapper ];

`buildPackages` comes into play whenever the build host is different from the target host. If you were for example cross-compiling a package on an x86 machine with an aarch64 target, then you would need a x86 asciidoc because it runs on the host that is building the packge but an aarch64 perl because the perl binary will be executed on the target host.
In non-cross-platform builds (normal builds with eg `nix-build . -A btrbk` instead of `nix-build . -A pkgsCross.aarch64-multiplatorm.btrbk` ) `buildPackages` is equivalent to `pkgs`.
