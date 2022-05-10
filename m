From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Tue, 10 May 2022 15:20:42 +0000
Message-ID: <147486.rc869372107@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r869372107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -176,30 +197,12 @@ in stdenv.mkDerivation rec {
> [...]
> -  else
> -    "";
> +  postInstall =
> +    if withBitshuffle then ''
> +      for file in $out/bin/*; do
> +          wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
> +      done
> +    '' else "";

```suggestion
  postInstall = lib.optionalString withBitshuffle ''
    for file in $out/bin/*; do
      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
    done
  '';
```
