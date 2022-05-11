From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Wed, 11 May 2022 11:56:32 +0000
Message-ID: <147486.rc870210718@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r870210718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -199,12 +199,11 @@ stdenv.mkDerivation rec {
> [...]
> -    if withBitshuffle && !stdenv.isDarwin then ''
> -      for file in $out/bin/*; do
> -          wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
> -      done
> -    '' else "";
> +  postInstall = lib.optionalString (withBitshuffle && !stdenv.isDarwin) ''
> +    for file in $out/bin/*; do
> +        wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins

```suggestion
      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
```
