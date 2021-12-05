From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sun, 05 Dec 2021 15:20:58 +0000
Message-ID: <148550.c986248794@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986248794
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this with CUDA enabled, with the overlay:
```nix
nixpkgs-blender3.pkgs.blender.override {
  cudaSupport = true;
  # cudatoolkit = nixpkgs-unstable.pkgs.cudatoolkit_11_4;
}
```

I had to replace `cudatoolkit` with the version above to be able to build it, as otherwise this error occurs (my gpu might be to new for the default cudatoolkit?):

```
...
make[2]: *** [intern/cycles/kernel/CMakeFiles/cycles_kernel_cuda.dir/build.make:2228: intern/cycles/kernel/kernel_sm_75.cubin] Error 139
...
make[1]: *** [CMakeFiles/Makefile2:3483: intern/cycles/kernel/CMakeFiles/cycles_kernel_cuda.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
(I can upload the full log, if it's relevant)

But although it compiles and runs with CUDA support, the Optix tab doesn't show up in the preferences under `System -> Cycles Render Devices`

Blender via flatpak/flathub shows the Optix tab for reference.

It might be useful to probably add a `blenderWithCuda` package with a newer cudatoolkit? And/or update the default cudatoolkit alltogether by that matter?
