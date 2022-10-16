From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add vulkanLayers option and default it to device-select, overlay
Date: Sun, 16 Oct 2022 20:17:29 +0000
Message-ID: <196310.rc996489590@nixpkgs.nixlore.dev>
In-Reply-To: <196310.patch.33a5279d6206@nixpkgs.nixlore.dev>
References: <196310@nixpkgs.nixlore.dev> <196310.patch.33a5279d6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196310#discussion_r996489590
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -119,7 +120,8 @@ self = stdenv.mkDerivation {
>      "-Dgallium-opencl=icd" # Enable the gallium OpenCL frontend
>      "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
>    ] ++ optional enablePatentEncumberedCodecs
> -    "-Dvideo-codecs=h264dec,h264enc,h265dec,h265enc,vc1dec";
> +    "-Dvideo-codecs=h264dec,h264enc,h265dec,h265enc,vc1dec"
> +  ++ lib.optionals (vulkanLayers != []) [ "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}" ];

You could simplify it to use `optional`.
