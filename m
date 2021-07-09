From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Fri, 09 Jul 2021 19:15:24 +0000
Message-ID: <129289.rc667162009@nixpkgs.nixlore.dev>
In-Reply-To: <129289.patch.63b1e6e48990@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.patch.63b1e6e48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r667162009
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -14,68 +15,191 @@
> [...]
> +              lib.optionalString (fileToCheckFor != null) ''
> +                echo "Checking bindist for ${fileToCheckFor} to ensure that is still used"
> +                if ! readelf -d ${buildExeGlob} | grep "${fileToCheckFor}"; then
> +                  echo >&2 "File ${fileToCheckFor} could not be found in ${binDistUsed.exePathForLibraryCheck} for arch ${stdenv.hostPlatform.system}, please check that ghcBinDists correctly reflect the bindist dependencies!"; exit 1;
> +                fi
> +
> +                echo "Checking that the nix package ${nixPackage} contains ${fileToCheckFor}"
> +                if ! test -e "${lib.makeLibraryPath [nixPackage]}/${fileToCheckFor}"; then

Nitpick: I feel like the following would be clearer if equivalent.

```suggestion
                if ! test -e "${lib.getLib nixPackage}/lib/${fileToCheckFor}"; then
```
