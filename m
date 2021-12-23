From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Singularity install (non-nixOS) fails to run example container
Date: Thu, 23 Dec 2021 21:56:15 +0000
Message-ID: <151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151916
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I successfully installed singularity on a non-nixOS linux system, then I went to try a demonstration container, a small alpine linux container

https://cloud.sylabs.io/library/_container/5baba5e594feb900016ea41c

I tried to open the container with 

```
singularity run alpine-container bash
```

but failed to run the container, citing conflicting glibc versions

```
singularity run alpine-container bash
INFO:    Converting SIF file to temporary sandbox...
FATAL:   while extracting alpine-container: root filesystem extraction failed: extract command failed: /nix/store/10lpzbif47sl14z6cjr5mn7vq1w5c9p4-singularity-3.8.5/bin/singularity: /lib/x86_64
-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/10lpzbif47sl14z6cjr5mn7vq1w5c9p4-singularity-3.8.5/bin/singularity)
/nix/store/10lpzbif47sl14z6cjr5mn7vq1w5c9p4-singularity-3.8.5/bin/singularity: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/10lpzbif47sl14z6cjr5mn7vq1
w5c9p4-singularity-3.8.5/bin/singularity)
: exit status 1
```

I tried to fix with `LD_PRELOAD`, but that can only fix one of the two versions, for some reason it appears to require both GLIBC_2.33 and 2.32.

### Steps To Reproduce
1. Be on a non-nixOS system
1. Download the container from sylabs cloud (I did manually for some networking reasons)
https://cloud.sylabs.io/library/_container/5baba5e594feb900016ea41c and named it alpine-container
1. nix-shell -p singularity
1. singularity run alpine-container bash


### Expected behavior

Should start a shell inside the container

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jbedo (hi!)

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-117-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(chris): `"nixpkgs-22.05pre340162.0c408a087b4"`
 - nixpkgs: `/home/chris/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151916
