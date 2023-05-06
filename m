From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA not available unexpectedly (WSL / Ubuntu / pytorchWithCuda)
Date: Sat, 06 May 2023 21:32:09 +0000
Message-ID: <230214.c1537226946@nixpkgs.nixlore.dev>
In-Reply-To: <230214@nixpkgs.nixlore.dev>
References: <230214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230214#issuecomment-1537226946
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out adding `LD_LIBRARY_PATH` makes both of these programs work. 

```
$ LD_LIBRARY_PATH="/usr/lib/wsl/lib" nix run --impure .#test_torch
torch.cuda.is_available:
True
```

I got the idea from https://github.com/NixOS/nixpkgs/blob/cd07e0258cf73e1bcbd0c9abc5513baa091ee801/pkgs/development/compilers/cudatoolkit/common.nix#L147 which says:

```
  autoPatchelfIgnoreMissingDeps = [
    # This is the hardware-dependent userspace driver that comes from
    # nvidia_x11 package. It must be deployed at runtime in
    # /run/opengl-driver/lib or pointed at by LD_LIBRARY_PATH variable, rather
    # than pinned in runpath
    "libcuda.so.1"
...
```

I didn't find a usable libcuda.so in my nix store (the only one that was not a stub was from `nvidia-x11` and it didn't work). I guess the only solution is to make sure the external one is present.
