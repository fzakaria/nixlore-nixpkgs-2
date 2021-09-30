From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Thu, 30 Sep 2021 19:28:18 +0000
Message-ID: <139887.rc719698067@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc718698563@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc718698563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r719698067
X-GitHub-Login: Artturin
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

done but upstream changed their versioning scheme to `2021.09.0+351` and nix-update updates the version to `2021.09.0%2B351` so i've commented the update script for now
