From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Sat, 27 May 2023 10:53:23 +0000
Message-ID: <233220.rc1207874590@nixpkgs.nixlore.dev>
In-Reply-To: <233220.patch.67f8f84a8bb3@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev> <233220.patch.67f8f84a8bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#discussion_r1207874590
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
> @@ -212,17 +212,20 @@ self = stdenv.mkDerivation {
>      "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
>    ] ++ lib.optional enablePatentEncumberedCodecs
>      "-Dvideo-codecs=h264dec,h264enc,h265dec,h265enc,vc1dec"
> -  ++ lib.optional (vulkanLayers != []) "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}";
> +  ++ lib.optional (vulkanLayers != []) "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}"
> +  ++ lib.optionals (lib.versionAtLeast version "23.1.0") [
> +    # does not make any sense
> +    "-Dandroid-libbacktrace=disabled"

nit: I'm not really a fan of that comment tbh because it makes a statement without any explanation/reasoning.
I assume `android-libbacktrace` is only useful for / only makes sense on Android?
Something like "# Only useful on Android:" would be a bit better IMO (but the current comment should be fine as well as `android` is in the name of the flag).

Makes me wonder why it's enabled by default though (is it even enabled on more platforms than `aarch64`?). Would be interesting if there's an upstream issue regarding this. (The Arch package sets that flag as well FWIW: https://gitlab.archlinux.org/archlinux/packaging/packages/mesa/-/blob/main/PKGBUILD)
