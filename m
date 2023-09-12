From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: migrate packages to by-name hierarchy
Date: Tue, 12 Sep 2023 04:54:03 +0000
Message-ID: <254417.rc1322381831@nixpkgs.nixlore.dev>
In-Reply-To: <254417.patch.bd08c0aa01d1@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev> <254417.patch.bd08c0aa01d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417#discussion_r1322381831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scimark/package.nix b/pkgs/by-name/sc/scimark/package.nix
> @@ -20,17 +20,21 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    installPhase = ''
> -    install -d $out/bin/
> -    install scimark4 $out/bin/
> +    runHook preInstall
> +
> +    install -Dm755 scimark4 -g $out/bin/

fails `install: missing destination file operand after 'scimark4'`
