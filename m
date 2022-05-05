From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 23:03:22 +0000
Message-ID: <147486.rc866374166@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866374166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -168,6 +176,31 @@ stdenv.mkDerivation rec {
> [...]
> +      "check_hkl"
> +    ] ++ lib.optionals withGui [ "crystfel" ];
> +  in if withBitshuffle then
> +    lib.intersperse "\n" (map (exe:
> +      "wrapProgram $out/bin/${exe} --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins")
> +      executables)
> +  else
> +    "";

```suggestion
  postInstall = let
    executables = [
      "indexamajig"
      "partialator"
      "get_hkl"
      "list_events"
      "cell_tool"
      "compare_hkl"
      "cell_explorer"
      "make_pixelmap"
      "whirligig"
      "ambigator"
      "partial_sim"
      "pattern_sim"
      "render_hkl"
      "process_hkl"
      "check_hkl"
    ] ++ lib.optionals withGui [ "crystfel" ];
  in lib.optionalString withBitshuffle
    lib.intersperse "\n" (map (exe:
      "wrapProgram $out/bin/${exe} --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins")
      executables);
```
We can't replace this with ``for file in $out/bin/ ; do ... ; done``?
