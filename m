From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 11 Apr 2023 21:56:40 +0000
Message-ID: <224927.c1504162357@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1504162357
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a number of packages are failing for real reasons, eg
```
$ nix-build -A cudaPackages.cudatoolkit
...
setting RPATH to: /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX:/nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/host-linux-x64
searching for dependencies of /nix/store/gd5mfpqx2pkmwcviz232n8m7r5yf96ka-cudatoolkit-11.8.0-lib/lib/libcudart.so.11.8.89
auto-patchelf: 16 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/lib/libcuinj64.so.11.8.87
error: auto-patchelf could not satisfy dependency libmlx5.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/lib/libcufile_rdma.so.1.4.0
error: auto-patchelf could not satisfy dependency librdmacm.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/lib/libcufile_rdma.so.1.4.0
error: auto-patchelf could not satisfy dependency libibverbs.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/lib/libcufile_rdma.so.1.4.0
error: auto-patchelf could not satisfy dependency libxshmfence.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/host-linux-x64/libQt6WebEngineCore.so.6
error: auto-patchelf could not satisfy dependency libxkbfile.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/host-linux-x64/libQt6WebEngineCore.so.6
error: auto-patchelf could not satisfy dependency libQt6WlShellIntegration.so.6 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/host-linux-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so
error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/host-linux-x64/Plugins/imageformats/libqtiff.so
warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/nvgpucs
warn: auto-patchelf ignoring missing libcom_err.so.2 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/libssl.so.10
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/libclx_api.so
error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucp.so.0 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libuct.so.0 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucs.so.0 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libucm.so.0 wanted by /nix/store/fwamqhjlmw6v174398dmyyr8xv268974-cudatoolkit-11.8.0/target-linux-x64/CollectX/clx
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
@SomeoneSerge it looks like `cudaPackages.cudatoolkit` built fine for you... any idea what could be going on here? maybe nixpkgs-review vs nix-build?
