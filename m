From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sat, 28 Jan 2023 18:44:28 +0000
Message-ID: <211548.c1407461522@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407461522
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running Fedora 37.
Could not trigger this bug on kernel 6.0.18.
On 6.1.7 it could be triggered with MGLRU much faster than without it.

I'm testing on a laptop with 8 GB RAM.
The test is as follows:
1. Run Debian 11 KDE x86 in qemu, wait until it fully boots to KDE: `sudo qemu-system-i386 -enable-kvm -m 1024 -smp 2 -drive file=/dev/sdc,if=virtio,cache=unsafe -nic user`
2. create empty 8 GB file on the host file system: `fallocate -l 8G file.bin`
3. read it into memory several times: `pv file.bin > /dev/null`
4. run reproducer from the first post

With 6.1.7+MGLRU reproducer usually hangs after the first try. Without MGLRU, it may take multiple `pv` invocations or `qemu` restarts.

Running `echo 3 > /proc/sys/vm/drop_caches` instantly helps the situation.
