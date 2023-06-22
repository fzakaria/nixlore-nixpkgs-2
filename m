From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dynamic Magma with `cudaSupport`
Date: Thu, 22 Jun 2023 18:07:10 +0000
Message-ID: <239237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239237
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Magma built without `static` but with `cudaSupport` currently fails to link with the default set of `cudaCapabilities`, as they tip the resulting binary over 2GB. (More info on why this happens at <https://eli.thegreenplace.net/2012/01/03/understanding-the-x64-code-models>.)

This likely happened as a result of switching to CUDA 11.8 as a default: https://github.com/NixOS/nixpkgs/pull/238622.

Thankfully, very shortly thereafter Magma built with `cudaSupport` defaulted to building with `static`, which does not seem to encounter this problem: https://github.com/NixOS/nixpkgs/pull/238465

Looking at the default `cudaCapabilities`, we can see we added two without removing any:
```bash
$ nix eval --json nixpkgs#cudaPackages_11_7.cudaFlags.cudaCapabilities
["6.0","6.1","6.2","7.0","7.2","7.5","8.0","8.6"]

$ nix eval --json nixpkgs#cudaPackages_11_8.cudaFlags.cudaCapabilities
["6.0","6.1","6.2","7.0","7.2","7.5","8.0","8.6","8.9","9.0"]
```
### Build log

https://gist.github.com/ConnorBaker/c246fd1c06a8696ed2477e86e406d8b3

### Additional context

Related: https://github.com/NixOS/nixpkgs/issues/220357.

~~I'm currently trying to build with variations of `mcmodel` to see if that can resolve the issue without further complications. If that fails, I think we need to look at pruning the default set of `cudaCapabilities` again.~~

EDIT: I was unable to get `-mcmodel=medium` or `-mcmodel=large` to work. I had tried to get it to work by using the current Magma derivation and adding a `preConfigure`. I changed a bunch of different flags, eventually giving up after having reached this monstrosity.
```nix
preConfigure = ''
  export CFLAGS+=' -m64 -mcmodel=large'
  export CUDAFLAGS+=' -m64 -mcmodel=large'
  export CXXFLAGS+=' -m64 -mcmodel=large'
  export FCFLAGS+=' -m64 -mcmodel=large'
  export FFLAGS+=' -m64 -mcmodel=large'
  export LDFLAGS+=' -m64 -mcmodel=large'
  export NIX_CFLAGS_COMPILE+=' -m64 -mcmodel=large'
  export NIX_CFLAGS_LINK+=' -m64 -mcmodel=large'
  export NIX_CXXSTDLIB_COMPILE+=' -m64 -mcmodel=large'
  export NIX_CXXSTDLIB_LINK+=' -m64 -mcmodel=large'
  export NIX_FFLAGS_COMPILE+=' -m64 -mcmodel=large'
  export NIX_FFLAGS_LINK+=' -m64 -mcmodel=large'
  export NVCC_PREPEND_FLAGS+=' -m64 -Xcompiler=-mcmodel=large'
  export NVCCFLAGS+=' -m64 -mcmodel=large'
'';
```
- https://gist.github.com/ConnorBaker/63de8bdcf105ba7db2355f3b5b9d2784

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239237
