From: "DorZion" <DorZion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: use cuda compatible libstdc++ when building with cuda support
Date: Sun, 04 Jun 2023 05:25:45 +0000
Message-ID: <235655.rc1216221447@nixpkgs.nixlore.dev>
In-Reply-To: <235655.patch.6e9c733ab5c5@nixpkgs.nixlore.dev>
References: <235655@nixpkgs.nixlore.dev> <235655.patch.6e9c733ab5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235655#discussion_r1216221447
X-GitHub-Login: DorZion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -41,8 +41,9 @@ let
>      url = "https://raw.githubusercontent.com/LizardByte/Sunshine/6702802829869547708dfec98db5b8cbef39be89/cmake/FindFFMPEG.cmake";
>      sha256 = "sha256:1hl3sffv1z8ghdql5y9flk41v74asvh23y6jmaypll84f1s6k1xa";
>    };
> +  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;

Maybe rename to `fixedStdenv`?
