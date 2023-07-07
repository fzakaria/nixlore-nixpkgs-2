From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Fri, 07 Jul 2023 05:53:28 +0000
Message-ID: <210067.rc1255277097@nixpkgs.nixlore.dev>
In-Reply-To: <210067.patch.37a10c3cb7f0@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.patch.37a10c3cb7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1255277097
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/engine-artifacts/default.nix b/pkgs/development/compilers/flutter/engine-artifacts/default.nix
> @@ -84,19 +135,31 @@ let
>    mkArtifactDerivation = { platform ? null, variant ? null, subdirectory ? null, archive, ... }@args:
>      let
>        artifactDirectory = if platform == null then null else "${platform}${lib.optionalString (variant != null) "-${variant}"}";
> -      archiveBasename = lib.removeSuffix ".${(lib.last (lib.splitString "." archive))}" archive;
> +      archiveExtension = ".${(lib.last (lib.splitString "." archive))}";
> +      archiveBasename = lib.removeSuffix archiveExtension archive;
> +      overrideUnpackCmd = builtins.elem archive [ "FlutterEmbedder.framework.zip" "FlutterMacOS.framework.zip" ];

fetchzip doesn't work for these archives?
