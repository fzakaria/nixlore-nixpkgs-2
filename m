From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Thu, 30 Sep 2021 07:33:19 +0000
Message-ID: <139887.rc719135649@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc718698563@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc718698563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r719135649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,141 +1,200 @@
> [...]
> -
> -  gwtSrc = fetchurl {
> -    url = "https://s3.amazonaws.com/rstudio-buildtools/gwt-${gwtVer}.zip";
> -    sha256 = "19x000m3jwnkqgi6ic81lkzyjvvxcfacw2j0vcfcaknvvagzhyhb";
> +  panmirror = mkYarnPackage {
> +    src = "${src}/src/gwt/panmirror/src/editor";
> +    packageJSON = src + "/src/gwt/panmirror/src/editor/package.json";
> +    yarnLock = src + "/src/gwt/panmirror/src/editor/yarn.lock";

The way `mkYarnPackage` is used is still an issue for ofborg as far as I can see.. Perhaps you should download `package.json` and `yarn.lock` into nixpkgs and evaluate them afterwards. The `gotify-server` package has a build recipe that does something like that, along with an `update.sh` script that updates all the necessary files.
