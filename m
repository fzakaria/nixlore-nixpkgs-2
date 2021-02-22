From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 22 Feb 2021 16:28:49 +0000
Message-ID: <95831.rc580391865@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc496285586@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc496285586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r580391865
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio-server.nix b/pkgs/development/r-modules/wrapper-rstudio-server.nix
> @@ -0,0 +1,40 @@
> +{ lib, runCommand, R, fontconfig, rstudio-server, wrapQtAppsHook, recommendedPackages, packages, qtbase }:
> +
> +let
> +  qtVersion = with lib.versions; "${major qtbase.version}.${minor qtbase.version}";
> +in
> +runCommand (rstudio-server.name + "-wrapper") {

I put it here to be consistent with the rstudio wrapper, I think this is a reasonable place for it.
