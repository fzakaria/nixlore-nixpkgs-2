From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Add support for building the Zink driver
Date: Mon, 23 May 2022 01:18:43 +0000
Message-ID: <122147.rc878959790@nixpkgs.nixlore.dev>
In-Reply-To: <122147.rc878902066@nixpkgs.nixlore.dev>
References: <122147@nixpkgs.nixlore.dev> <122147.rc878902066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122147#discussion_r878959790
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -144,7 +145,8 @@ self = stdenv.mkDerivation {
>      ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal ]
>      ++ lib.optionals stdenv.isDarwin [ libunwind ]
>      ++ lib.optionals enableOpenCL [ libclc llvmPackages.clang llvmPackages.clang-unwrapped ]
> -    ++ lib.optional withValgrind valgrind-light;
> +    ++ lib.optional withValgrind valgrind-light
> +    ++ lib.optional (elem "zink" galliumDrivers) vulkan-loader;

I added a comment. gallium-drivers=auto is really annoying (e.g. it won't build r600 for AMD GPUs on ARM even though there are ARM SoCs with RDNA2 GPUs and you can put an AMD GPU on an ARM desktop just fine)
