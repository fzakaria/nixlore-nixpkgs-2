From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Tue, 28 Jul 2020 17:20:44 +0000
Message-ID: <93946.c665168857@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#issuecomment-665168857
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos  I marked this WIP because I'm also concerned about regressions in ff4481bada95e75f2f9fbdfcc3e605c0f560bd05.

```
$ find `nix-build -A mesa_drivers` -name \*.so\* -type f | xargs readelf -n
File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/i915_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 2368960098c4ebc32b23d97d516d5d4abefb4e2f

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/i965_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 2368960098c4ebc32b23d97d516d5d4abefb4e2f

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/radeon_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 2368960098c4ebc32b23d97d516d5d4abefb4e2f

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/r200_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 2368960098c4ebc32b23d97d516d5d4abefb4e2f

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/nouveau_vieux_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 2368960098c4ebc32b23d97d516d5d4abefb4e2f

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/radeonsi_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/nouveau_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/swrast_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/kms_swrast_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/iris_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/r300_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/r600_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/vmwgfx_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/virtio_gpu_dri.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 75fba4914990966831d7cf85e525770d868c1ab9

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/r600_drv_video.so

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/radeonsi_drv_video.so

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/dri/nouveau_drv_video.so

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/vdpau/libvdpau_r300.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/vdpau/libvdpau_r600.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/vdpau/libvdpau_radeonsi.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/vdpau/libvdpau_nouveau.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/d3d/d3dadapter9.so.1.0.0

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 5630f668630388d1f46b11c54117d16b0c75b69e

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libXvMCr600.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libXvMCnouveau.so.1.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libxatracker.so.2.5.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libvulkan_intel.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 9d2f81e6a959ecf55acc1f5e1c34e14d980221c4

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libvulkan_radeon.so

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 955bd5fbe91cb8c722cf750b483c2376ba0f3faa

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libEGL_mesa.so.0.0.0

File: /nix/store/c7sg1y7z9s13bnc117blfxqsjf6qmnv5-mesa-custom-20.1.4-drivers/lib/libGLX_mesa.so.0.0.0
```

`si_disk_cache_create` is included in a bunch of these libraries, including the non-radeon ones, which is odd.
