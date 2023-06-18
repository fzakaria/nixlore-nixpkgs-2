From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1.cudatoolkit: Fix build failure over missing QT dependencies
Date: Sun, 18 Jun 2023 00:51:19 +0000
Message-ID: <238341.c1595912007@nixpkgs.nixlore.dev>
In-Reply-To: <238341@nixpkgs.nixlore.dev>
References: <238341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238341#issuecomment-1595912007
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses the following build failure for `cudaPackages_12_1.cudatoolkit` on `nixpkgs-23.05` and `nixpkgs-unstable-2023-06-17`:
```
error: auto-patchelf could not satisfy dependency libcurl.so.4 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/target-linux-x64/CollectX/clx
error: auto-patchelf could not satisfy dependency libcurl.so.4 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/target-linux-x64/CollectX/libclx_api.so
error: auto-patchelf could not satisfy dependency libgstaudio-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstvideo-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstpbutils-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstallocators-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstapp-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstbase-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
error: auto-patchelf could not satisfy dependency libgstreamer-1.0.so.0 wanted by /nix/store/l99hfvpf0ll98j5bvmygkzs3wyadf54m-cudatoolkit-12.1.1/host-linux-x64/libQt6Multimedia.so.6
auto-patchelf failed to find all the required dependencies.
```
The change introduces a dependency on three packages, if and only if the requested version is at least 12.1:
- `curlMinimal`
- `gst_all_1.gstreamer`
- `gst_all_1.gst-plugins-base`

I've verified that 11.8 and 12.0 succeed in realization without this change.
