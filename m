From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Thu, 23 Sep 2021 14:40:41 +0000
Message-ID: <138343.rc714867336@nixpkgs.nixlore.dev>
In-Reply-To: <138343.rc713107866@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.rc713107866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r714867336
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> +      mkdir -p $out
> +      rm "bin/"*.bat
> +      mv * $out
>  
> -  src = fetchurl {
> -    url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
> -    sha256 = "sha256-Je69ubsuFl5LqO+/j/lDxF1Pw52//CwcqgWejdgTZ18=";
> +      for p in $(ls $out/bin/) ; do

Thanks, will do that change though I need to rebase first.
