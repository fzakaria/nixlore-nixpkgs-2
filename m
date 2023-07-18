From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-framework: init at 0.72.9
Date: Tue, 18 Jul 2023 11:13:04 +0000
Message-ID: <238469.rc1266620647@nixpkgs.nixlore.dev>
In-Reply-To: <238469.rc1259726697@nixpkgs.nixlore.dev>
References: <238469@nixpkgs.nixlore.dev> <238469.rc1259726697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238469#discussion_r1266620647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20798,6 +20798,10 @@ with pkgs;
>  
>    ghcid = haskellPackages.ghcid.bin;
>  
> +  gr-framework = libsForQt5.callPackage ../development/libraries/gr-framework {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

~~That's a regression, that shouldn't happen.~~

~~Please see the end of ``doc/stdenv/platform-notes.chapter.md`` how to use the apple_11_0_sdk correct.~~

Wait, that doesn't work with ``libsForQt5.callPackage``.
