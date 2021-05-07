From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_vulkan:_1.2.162.0_=E2=86=92_1.2.176.0?=
Date: Fri, 07 May 2021 20:40:12 +0000
Message-ID: <122061.rc628504791@nixpkgs.nixlore.dev>
In-Reply-To: <122061.patch.95bba7f5f297@nixpkgs.nixlore.dev>
References: <122061@nixpkgs.nixlore.dev> <122061.patch.95bba7f5f297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122061#discussion_r628504791
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -61,36 +64,39 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Wno-dev"
>    ];
> 
> -  # Include absolute paths to layer libraries in their associated
> -  # layer definition json files.
> -  patchPhase = ''
> -    sed "s|\([[:space:]]*set(INSTALL_DEFINES \''${INSTALL_DEFINES} -DRELATIVE_LAYER_BINARY=\"\)\(\$<TARGET_FILE_NAME:\''${TARGET_NAME}>\")\)|\1$out/lib/\2|" -i layers/CMakeLists.txt
> -  '';

Moved to [line 70](https://github.com/NixOS/nixpkgs/pull/122061/files/95bba7f5f297f20cc4d0ca3e10b1454c98ba8574#diff-034b20a1ba14e6838fb82fbefa0cc27bafc30cbffb875ba21ed97e3fca34e198R70-R75) and updated to use `postPatch` instead of `patchPhase`. See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md.
