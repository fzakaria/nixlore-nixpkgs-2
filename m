From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speexdsp: fix crashes with easyeffects
Date: Sun, 01 Oct 2023 10:19:22 +0000
Message-ID: <257996.rc1342112569@nixpkgs.nixlore.dev>
In-Reply-To: <257996.patch.7c139daa0756@nixpkgs.nixlore.dev>
References: <257996@nixpkgs.nixlore.dev> <257996.patch.7c139daa0756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257996#discussion_r1342112569
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27057,7 +27057,10 @@ with pkgs;
>  
>    libcardiacarrest = callPackage ../misc/libcardiacarrest { };
>  
> -  easyeffects = callPackage ../applications/audio/easyeffects { };
> +  easyeffects = callPackage ../applications/audio/easyeffects {
> +    # Fix crashes with speexdsp effects
> +    speexdsp = pkgs.speexdsp.override { withFftw3 = false; };

```suggestion
    speexdsp = speexdsp.override { withFftw3 = false; };
```
