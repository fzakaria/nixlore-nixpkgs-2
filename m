From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker: glibc patch
Date: Wed, 29 Jul 2020 21:39:26 +0000
Message-ID: <93511.c665943103@nixpkgs.nixlore.dev>
In-Reply-To: <93511@nixpkgs.nixlore.dev>
References: <93511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93511#issuecomment-665943103
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing the patch from https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/nvidia-docker/default.nix#L6 compiles, and I did a quick test with
> 
> ```
> docker run --gpus all --rm -it nvidia/cuda:10.2-base bash -c 'ln -sf /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.* /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.1; ln -sf /usr/lib/x86_64-linux-gnu/libcuda.so.* /usr/lib/x86_64-linux-gnu/libcuda.so.1; nvidia-smi'
> ```
> 
> but did NOT test a patchelf-ed binary.

I'm pretty sure this change made the patch redundant:
https://sourceware.org/git/?p=glibc.git;a=blobdiff;f=elf/readelflib.c;h=499cccbcfcc10fdc33c738c297166faa69f055cd;hp=09f5858426e24facd36ab54f0a116796d6addaa5;hb=58e8f5fd2ba47b6dc47fd4d0a35e4175c7c87aaa;hpb=e7c8ffe4ec059da1523c093d6a240cd87d154df2

comparing it to the patch:
https://sourceware.org/bugzilla/attachment.cgi?id=11444

Though I'm not completely sure, so someone else needs to confirm this.
