From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:14:23 +0000
Message-ID: <95831.rc496285699@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r496285699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio-server.nix b/pkgs/development/r-modules/wrapper-rstudio-server.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  qtVersion = with lib.versions; "${major qtbase.version}.${minor qtbase.version}";
> +in
> +runCommand (rstudio-server.name + "-wrapper") {
> +  preferLocalBuild = true;
> +  allowSubstitutes = false;
> +
> +  nativeBuildInputs = [wrapQtAppsHook];

prefered style
```suggestion
  nativeBuildInputs = [ wrapQtAppsHook ];
```
please apply elsewhere
