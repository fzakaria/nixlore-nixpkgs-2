From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: add build options
Date: Thu, 25 Nov 2021 21:37:44 +0000
Message-ID: <147190.c979478835@nixpkgs.nixlore.dev>
In-Reply-To: <147190@nixpkgs.nixlore.dev>
References: <147190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147190#issuecomment-979478835
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that if I build without Qt, Citra won't find the GPU drivers:
```
libGL error: MESA-LOADER: failed to open radeonsi: /nix/store/kgzhnlza09sw2kzzvmp3jp0bypsglqkp-libdrm-2.4.108/lib/libdrm_nouveau.so.2: undefined symbol: drmCloseBufferHandle (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /nix/store/kgzhnlza09sw2kzzvmp3jp0bypsglqkp-libdrm-2.4.108/lib/libdrm_nouveau.so.2: undefined symbol: drmCloseBufferHandle (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  149 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  100
  Current serial number in output stream:  101
```

I should have tested for this...
Why is it looking for `radeonsi` and not `amdgpu` though?

EDIT: Tried adding `libGL` to buildInputs, nothing changed.
EDIT 2: I'm using an AMD Vega 6 (iGPU from Ryzen 4500U)
