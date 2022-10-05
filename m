From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Wed, 05 Oct 2022 21:09:52 +0000
Message-ID: <194457.rc988356666@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc988343569@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc988343569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r988356666
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    bison
> +    cdrkit
> +    cpio
> +    flex
> +    getopt
> +    makeWrapper
> +    pkg-config
> +    qemu

Yes, otherwise:

```
qemu-img create -f raw blank-disk-1s.raw 512
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1s.qcow2 512
qemu-img create -f raw blank-disk-1K.raw 1K
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1K.qcow2 1K
qemu-img create -f raw blank-disk-1M.raw 1M
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1M.qcow2 1M
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
make[3]: *** [Makefile:723: blank-disk-1s.raw] Error 127
make[3]: *** Waiting for unfinished jobs....
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
make[3]: *** [Makefile:726: blank-disk-1s.qcow2] Error 127
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
make[3]: *** [Makefile:732: blank-disk-1K.qcow2] Error 127
make[3]: *** [Makefile:729: blank-disk-1K.raw] Error 127
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
/nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash: line 1: qemu-img: command not found
make[3]: *** [Makefile:735: blank-disk-1M.raw] Error 127
make[3]: *** [Makefile:738: blank-disk-1M.qcow2] Error 127
```
