From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 16:37:01 +0000
Message-ID: <139887.rc718698563@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718698563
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

I think this is what causing the failure in ofborg:

https://gist.github.com/GrahamcOfBorg/d368e6c102a2f241971aba08f121c320

Because that's an attempt to import from derivation... 

https://nixos.wiki/wiki/Import_From_Derivation
