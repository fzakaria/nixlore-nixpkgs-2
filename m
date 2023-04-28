From: "mped-oticon" <mped-oticon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation
Date: Fri, 28 Apr 2023 13:34:31 +0000
Message-ID: <224282.c1527573143@nixpkgs.nixlore.dev>
In-Reply-To: <224282@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282#issuecomment-1527573143
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore my previous reply, it is wrong.

It turns out to be vma-writer.c uses O_DIRECT which is incompatible with tmpfs.
(https://lore.kernel.org/lkml/45A29EC2.8020502@tmr.com/)

Also, going to qemu 7.2.0 didn't fix it.
(FYI, proxmox's patch does not apply to qemu 7.2.1)


Easily tested by writing to /dev/shm which is tmpfs:
```
❯ vma create output.vma -c /nix/store/wv1aszaw5lnb0bjb04c0lsjyi1gd6s31-qemu-server.conf/qemu-server.conf drive-virtio0=/nix/store/a6210h9mh6g9vq4qrjcn706wnz3mg725-proxmox-gitlabrunner-mirroring-1/nixos.img

❯ vma create /dev/shm/output.vma -c /nix/store/wv1aszaw5lnb0bjb04c0lsjyi1gd6s31-qemu-server.conf/qemu-server.conf drive-virtio0=/nix/store/a6210h9mh6g9vq4qrjcn706wnz3mg725-proxmox-gitlabrunner-mirroring-1/nixos.img
vma: ../util/error.c:59: error_setv: Assertion `*errp == NULL' failed.
Aborted (core dumped)
```
