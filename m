From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Sat, 30 Apr 2022 17:45:02 +0000
Message-ID: <170460.c1114026471@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-1114026471
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that when building a netboot image, there are duplicate packages, at different levels, which also increases the size of the final image.
How do I fix this?

```
zstd -d /boot/rescue-initrd -o ~/.tmp/image.cpio
cat ~/.tmp/image.cpio | (cpio -i && cpio -i)

52824 blocks
cpio: Malformed number 00000dev
cpio: Malformed number 0000dev/
cpio: Malformed number 000dev/
cpio: Malformed number 00dev/
cpio: Malformed number 0dev/
cpio: Malformed number dev/
cpio: Malformed number ev/
cpio: Malformed number v/
cpio: Malformed number /
cpio: warning: skipped 8192 bytes of junk
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/insmod-list not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/kernel/arch/x86/crypto/crc32c-intel.ko.xz not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/kernel/arch/x86/crypto/crct10dif-pclmul.ko.xz not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/kernel/block/t10-pi.ko.xz not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/kernel/crypto/async_tx/async_memcpy.ko.xz not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/kernel/crypto/async_tx/async_pq.ko.xz not created: newer or same age version exists
...
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/modules.devname not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/modules.softdep not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/modules.symbols not created: newer or same age version exists
cpio: nix/store/il1cvfymlvhypidy5fgi0533w7kark87-linux-5.15.35-modules-shrunk/lib/modules/5.15.35/modules.symbols.bin not created: newer or same age version exists
1821815 blocks


ls ./nix/store | cut -d- -f2- | sort
acl-2.3.1
attr-2.5.1
audit-2.8.5
bash-5.1-p16
bash-interactive-5.1-p16
brotli-1.0.9-lib
bzip2-1.0.6.0.2
bzip2-1.0.6.0.2-bin
coreutils-9.0
...
squashfs.img
...
xz-5.2.5-bin
zlib-1.2.12
zstd-1.5.2
zstd-1.5.2-bin


unsquashfs -d ~/.tmp/image ./nix/store/*-squashfs.img

ls ./image | cut -d- -f2- | sort
acl-2.3.1
acl-2.3.1-bin
acl-2.3.1-doc
acl-2.3.1-man
alsa-firmware-1.2.4
append-initrd-secrets
attr-2.5.1
attr-2.5.1-bin
attr-2.5.1-doc
attr-2.5.1-man
audit-2.8.5
audit-2.8.5-bin
audit-disable
audit-stop
audit-tmpdir.sh
...
xz-5.2.5
xz-5.2.5-bin
xz-5.2.5-doc
xz-5.2.5-man
zd1211-firmware-1.5
zfs-kernel-2.1.4-5.15.35
zfs-user-2.1.4
zip-3.0
zlib-1.2.12
zpool-sync-shutdown
zstd-1.5.2
zstd-1.5.2-bin
zstd-1.5.2-man
```

cc @Enzime @blaggacao @Ericson2314 @FRidh
