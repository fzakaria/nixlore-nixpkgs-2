From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethminer-free no longer works with rocm
Date: Fri, 24 Dec 2021 13:47:18 +0000
Message-ID: <151994.c1000845341@nixpkgs.nixlore.dev>
In-Reply-To: <151994@nixpkgs.nixlore.dev>
References: <151994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151994#issuecomment-1000845341
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I checked again, but I got the update:
```bash
$ ll /run/opengl-driver
lrwxrwxrwx 69 root root  1 Jan  1970 etc -> /nix/store/y15n95blhmlyrv8gp7z2jbhvwkwn9naw-rocm-opencl-icd-4.5.2/etc
lrwxrwxrwx 77 root root  1 Jan  1970 include -> /nix/store/d9j5dcd0q0j77wvkgpwyszf1y1z6bb13-rocm-opencl-runtime-4.5.2/include
dr-xr-xr-x  - root root  1 Jan  1970 lib
dr-xr-xr-x  - root root  1 Jan  1970 share
```

I also tried
```bash
$ nix-build -A rocm-opencl-icd  # In a nixpkgs checkout
/nix/store/y15n95blhmlyrv8gp7z2jbhvwkwn9naw-rocm-opencl-icd-4.5.2
$ export OCL_ICD_VENDORS="$(pwd)/result/etc/OpenCL/vendors/"
$ nix run '.#ethminer-free' -- --list-devices


ethminer 0.19.0
Build: linux/release/gnu

 Id Pci Id    Type Name                          CL    Total Memory  Cl Max Alloc  Cl Max W.Grp
--- --------- ---- ----------------------------- ----  ------------  ------------  ------------
  0 0e:00.0   Gpu  gfx1010:xnack-                Yes        7.98 GB       7.98 GB      256.00 B
```
