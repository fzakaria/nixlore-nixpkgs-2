From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 26 Jul 2023 02:23:05 +0000
Message-ID: <240498.c1650874199@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1650874199
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as ready for review. Still running `nixpkgs-review` on this, but it looks mostly clean. Aside from the usual TensorRT and Mathematica failures, I'm seeing a `cudatoolkit-10.1` and `cudatoolkit-10.2` failure, and failures related to `xformers`. I'll see if I can reproduce those on `master`.

---

EDIT: I was able to reproduce them on `master`, so it's unrelated to this PR.

- [x] `cudaPackages_10_1.cudatoolkit`: patchelf: getting info about '/nix/store/60nwn9h1cg9k08qynz02n0v4rxh7dzll-cudatoolkit-10.1.243/lib64/libnvrtc.so': No such file or directory
- [x] `cudaPackages_10_2.cudatoolkit`: patchelf: getting info about '/nix/store/z1q4lpfw1aj6r0p8sph0n92ydi0xbg70-cudatoolkit-10.2.89/lib64/libnvrtc.so': No such file or directory
- [x] `python310Packages.xformers`: CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
- [x] `python311Packages.xformers`: CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
