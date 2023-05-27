From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Sat, 27 May 2023 11:36:23 +0000
Message-ID: <233220.rc1207898652@nixpkgs.nixlore.dev>
In-Reply-To: <233220.rc1207874590@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev> <233220.rc1207874590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#discussion_r1207898652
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

Ah, that makes sense, thanks for the explanation! :)
