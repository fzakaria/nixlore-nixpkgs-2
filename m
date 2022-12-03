From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sat, 03 Dec 2022 18:45:09 +0000
Message-ID: <166858.c1336216720@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1336216720
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried rolling the PR back to lxd 5.7. Which allows me to create a VM, but they crash on start. This was also run with `images:alpine/3.17`.
> 
> ```
> KVM internal error. Suberror: 1
> ...
> ```

After much troubleshooting, I discovered this is due to the OVMF files. I was able to copy a set of OVMF files from the LXD snap and start VMs. I tried bumping edk2 (and the downstream OVMF) in #204052 but that made no difference. So I suspect maybe they're being generated incorrectly? I verified this on both an AMD nested VM and an Intel physical machine.

I could replicate the failure using the following command. With the nixpkgs OVMF code I get no serial output. With the LXD snap OVMF code it outputs its attempts to boot from the (missing) disk and network.

```
/nix/store/n12432cd9biha7wgx0q9pa33ysyxd296-qemu-host-cpu-only-7.1.0/bin/qemu-system-x86_64 -drive if=pflash,format=raw,unit=0,readonly=on,file=OVMF_CODE.fd -nographic -enable-kvm
```

@ifd3f does this PR work for you? Are you able to successfully create VMs with it?
