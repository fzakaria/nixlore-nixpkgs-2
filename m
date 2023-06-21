From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-framework: init at 0.72.9
Date: Wed, 21 Jun 2023 17:12:49 +0000
Message-ID: <238469.rc1237333643@nixpkgs.nixlore.dev>
In-Reply-To: <238469.patch.62f5b9eeec65@nixpkgs.nixlore.dev>
References: <238469@nixpkgs.nixlore.dev> <238469.patch.62f5b9eeec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238469#discussion_r1237333643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20780,6 +20780,10 @@ with pkgs;
>  
>    ghcid = haskellPackages.ghcid.bin;
>  
> +  gr-framework = libsForQt5.callPackage ../development/libraries/gr-framework {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

```suggestion
    inherit (darwin.apple_sdk_11_0) stdenv;
```
that is already done behind the scenes
