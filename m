From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Sun, 12 Nov 2023 03:36:06 +0000
Message-ID: <259068.c1806990325@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1806990325
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building ``torchWithRocm``, do you get the deprecated include warnings like with ``2.0.1``?
Like this:
```console
In file included from /build/source/aten/src/ATen/native/hip/CumprodKernel.hip:3:
In file included from /build/source/aten/src/ATen/core/TensorBase.h:3:
In file included from /build/source/c10/core/Device.h:3:
In file included from /build/source/c10/core/DeviceType.h:8:
In file included from /build/source/c10/macros/Macros.h:247:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/hip_runtime.h:38:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/../../../include/hip/hip_runtime.h:62:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/amd_detail/amd_hip_runtime.h:38:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/amd_detail/../../../../include/hip/amd_detail/amd_hip_runtime.h:105:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/hip_runtime_api.h:38:
In file included from /nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/../../../include/hip/hip_runtime_api.h:490:
/nix/store/smh1zwnph80y3ljzbp7x73vgbc416y88-rocm-merged/hip/include/hip/surface_types.h:32:2: warning: "surface_types.h has moved to /nix/store/lm7mbxnw9bfsarhy3dvcpay7z9rw0mrj-clr-5.7.1/include/hip and package include paths have changed. Provide include path as /nix/store/lm7mbxnw9bfsarhy3dvcpay7z9rw0mrj-clr-5.7.1/include when using cmake packages." [-W#warnings]
#warning "surface_types.h has moved to /nix/store/lm7mbxnw9bfsarhy3dvcpay7z9rw0mrj-clr-5.7.1/include/hip and package include paths have changed. Provide include path as /nix/store/lm7mbxnw9bfsarhy3dvcpay7z9rw0mrj-clr-5.7.1/include when using cmake packages."
 ^
```

Asking because of this problem... #266895
