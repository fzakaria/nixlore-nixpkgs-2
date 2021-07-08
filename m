From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuda on wsl can't detect gpu
Date: Thu, 08 Jul 2021 23:39:02 +0000
Message-ID: <129702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129702
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am currently trying to use cuda on wsl with nix, but running samples it can never find a cuda capable device.

I followed the wiki: https://nixos.wiki/wiki/Nvidia#CUDA
but the FHS approach completely overshadows `/usr/lib/wsl/drivers` where the appropriate wsl drivers should be and the nix-shell approach also can't find my gpu.

running the examples by just installing the cuda-toolkit via nvidia's repository does work, as in:
```console
$ sudo apt-key adv --fetch-keys http://developer.download.nvidia.com/compute/cuda/repos/ubuntu1804/x86_64/7fa2af80.pub
$ sudo sh -c 'echo "deb http://developer.download.nvidia.com/compute/cuda/repos/ubuntu1804/x86_64 /" > /etc/apt/sources.list.d/cuda.list'
$ sudo apt-get update
$ sudo apt-get install -y cuda-toolkit-11-0
```
But even just `nix-shell -p python` will make it fail to run, even with the cudatoolkit installed like that.

**To Reproduce**
Steps to reproduce the behavior:
1. follow https://docs.nvidia.com/cuda/wsl-user-guide/index.html#getting-started
   - as in make sure wsl2 is installed
   - and the wsl nvidia driver is installed
2. `nix-shell cuda-shell.nix`
3. `cd /usr/local/cuda/samples/4_Finance/BlackScholes/`
4. `sudo make`
5. `./BlackScholes`

**Expected behavior**
```
[./BlackScholes] - Starting...
GPU Device 0: "Turing" with compute capability 7.5

Initializing data...
...allocating CPU memory for options.
...allocating GPU memory for options.
...generating input data in CPU mem.
...copying input data to GPU mem.
Data init done.
...
```
**Additional context**
nix-shell i am using:
```nix
# cuda-shell.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
   name = "cuda-env-shell";
   buildInputs = with pkgs; [
     git gitRepo gnupg autoconf curl
     procps gnumake utillinux m4 gperf unzip
     cudatoolkit linuxPackages.nvidia_x11
     libGLU libGL
     xorg.libXi xorg.libXmu freeglut
     xorg.libXext xorg.libX11 xorg.libXv xorg.libXrandr zlib 
     ncurses5 stdenv.cc binutils
   ];
   shellHook = ''
      export CUDA_PATH=${pkgs.cudatoolkit}
      export LD_LIBRARY_PATH=${pkgs.linuxPackages.nvidia_x11}/lib:${pkgs.ncurses5}/lib
      export EXTRA_LDFLAGS="-L/lib -L${pkgs.linuxPackages.nvidia_x11}/lib"
      export EXTRA_CCFLAGS="-I/usr/include"
   '';          
}
```
**Notify maintainers**

Not sure if this is actually a cuda issue or more a nix on wsl issue, since the nix-shell behaves so weirdly?
also not sure who to ping about cuda issues?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.128-microsoft-standard, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(tachikoma): `"nixpkgs-21.11p.4c0834929ca"`
 - nixpkgs: `/home/tachikoma/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129702
