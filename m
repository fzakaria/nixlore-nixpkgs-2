From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Thu, 06 Apr 2023 01:55:47 +0000
Message-ID: <224646.c1498385913@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1498385913
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I think these changes are breaking cuda for us. We are using
```nix
pkgs.linuxPackages_6_1.nvidia_x11
pkgs.cudaPackages_12.cudatoolkit
pkgs.cudaPackages_12.cudatoolkit.lib
```
in [this flake](https://github.com/eomii/rules_ll/blob/main/flake.nix) and just noticed this because it blocks `nix flake update`. I'm a bit confused because grepping `not found` in the log below doesn't even find libcuda itself 😅

Error log: [error.txt](https://github.com/NixOS/nixpkgs/files/11165552/error.txt)

Last couple lines of log:

```
auto-patchelf: 16 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/nvgpucs
warn: auto-patchelf ignoring missing libcom_err.so.2 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/libssl.so.10
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucp.so.0 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libuct.so.0 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucs.so.0 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucm.so.0 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/target-linux-x64/CollectX/libclx_api.so
error: auto-patchelf could not satisfy dependency libxshmfence.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/host-linux-x64/libQt6WebEngineCore.so.6
error: auto-patchelf could not satisfy dependency libxkbfile.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/host-linux-x64/libQt6WebEngineCore.so.6
error: auto-patchelf could not satisfy dependency libQt6WlShellIntegration.so.6 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/host-linux-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so
error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
error: auto-patchelf could not satisfy dependency libmlx5.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/lib/libcufile_rdma.so.1.5.1
error: auto-patchelf could not satisfy dependency librdmacm.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/lib/libcufile_rdma.so.1.5.1
error: auto-patchelf could not satisfy dependency libibverbs.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/lib/libcufile_rdma.so.1.5.1
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/cdab365ncgr42a1rh2g43zf0lv7x7i8y-cudatoolkit-12.0.1/lib/libcuinj64.so.12.0.146
auto-patchelf failed to find all the required dependencies.
```

cc @SpamDoodler
