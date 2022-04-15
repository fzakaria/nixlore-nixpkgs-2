From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd: fix reproducibility problems
Date: Fri, 15 Apr 2022 00:19:35 +0000
Message-ID: <165892.c1099736912@nixpkgs.nixlore.dev>
In-Reply-To: <165892@nixpkgs.nixlore.dev>
References: <165892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165892#issuecomment-1099736912
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an excerpted diffoscope output. It just sets the number of hardlinks to 0 for all files. I checked again and the kernel is fine with loading such a file.

```
--- miia
+++ miib
│   --- miia-content
├── +++ miib-content
│ ├── file list
│ │ @@ -1,742 +1,742 @@
│ │ -drwxr-xr-x   2        0        0        0 1970-01-01 00:00:01.000000 dev
│ │ -drwxr-xr-x   3        0        0        0 1970-01-01 00:00:01.000000 etc
│ │ -lrwxrwxrwx   1        0        0       54 1970-01-01 00:00:01.000000 etc/mdadm.conf -> /nix/store/fkcrvysnak1phsgs5n887a3qmbq4yi5j-mdadm.conf
│ │ -drwxr-xr-x   2        0        0        0 1970-01-01 00:00:01.000000 etc/modprobe.d
│ │ -lrwxrwxrwx   1        0        0       75 1970-01-01 00:00:01.000000 etc/modprobe.d/debian.conf -> /nix/store/gxxwwldajnhp92vykpl7pzy0zfxj2618-kmod-debian-aliases.conf-22-1.1
│ │ -lrwxrwxrwx   1        0        0       58 1970-01-01 00:00:01.000000 etc/modprobe.d/nixos.conf -> /nix/store/grg0dmf8kkqcafgfd705rk9q656jc43l-etc-nixos.conf
│ │ -lrwxrwxrwx   1        0        0       72 1970-01-01 00:00:01.000000 etc/modprobe.d/ubuntu.conf -> /nix/store/xan4yq3rfx5l7g5cdpalm8g3bwk3lmgy-initrd-kmod-blacklist-ubuntu
│ │ -lrwxrwxrwx   1        0        0       59 1970-01-01 00:00:01.000000 init -> /nix/store/59ybsfdy4anchhykcs6wibbcawz1nxz3-stage-1-init.sh
│ │ -drwxr-xr-x   3        0        0        0 1970-01-01 00:00:01.000000 nix
│ │ -drwxrwxr-t   6        0        0        0 1970-01-01 00:00:01.000000 nix/store
│ │ -dr-xr-xr-x   4        0        0        0 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils
│ │ -dr-xr-xr-x   2        0        0        0 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/[ -> busybox
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/[[ -> busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/acpid -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/add-shell -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/addgroup -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/adduser -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/adjtimex -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arch -> busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arp -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arping -> ../bin/busybox
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ascii -> busybox
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ash -> busybox
│ │ --r-xr-xr-x   1        0        0    20816 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ata_id
│ │ -lrwxrwxrwx   1        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/awk -> busybox
[...]
│ │ +drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 dev/
│ │ +drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 etc/
│ │ +lrwxrwxrwx   0        0        0       54 1970-01-01 00:00:01.000000 etc/mdadm.conf -> /nix/store/fkcrvysnak1phsgs5n887a3qmbq4yi5j-mdadm.conf
│ │ +drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 etc/modprobe.d/
│ │ +lrwxrwxrwx   0        0        0       75 1970-01-01 00:00:01.000000 etc/modprobe.d/debian.conf -> /nix/store/gxxwwldajnhp92vykpl7pzy0zfxj2618-kmod-debian-aliases.conf-22-1.1
│ │ +lrwxrwxrwx   0        0        0       58 1970-01-01 00:00:01.000000 etc/modprobe.d/nixos.conf -> /nix/store/grg0dmf8kkqcafgfd705rk9q656jc43l-etc-nixos.conf
│ │ +lrwxrwxrwx   0        0        0       72 1970-01-01 00:00:01.000000 etc/modprobe.d/ubuntu.conf -> /nix/store/xan4yq3rfx5l7g5cdpalm8g3bwk3lmgy-initrd-kmod-blacklist-ubuntu
│ │ +lrwxrwxrwx   0        0        0       59 1970-01-01 00:00:01.000000 init -> /nix/store/59ybsfdy4anchhykcs6wibbcawz1nxz3-stage-1-init.sh
│ │ +drwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 nix/
│ │ +drwxrwxr-t   0        0        0        0 1970-01-01 00:00:01.000000 nix/store/
│ │ +dr-xr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/
│ │ +dr-xr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/[ -> busybox
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/[[ -> busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/acpid -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/add-shell -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/addgroup -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/adduser -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/adjtimex -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arch -> busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arp -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0       14 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/arping -> ../bin/busybox
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ascii -> busybox
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ash -> busybox
│ │ +-r-xr-xr-x   0        0        0    20816 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/ata_id
│ │ +lrwxrwxrwx   0        0        0        7 1970-01-01 00:00:01.000000 nix/store/0m5wkl6fr9x4gbnv75dz5jga7l5h3kv7-extra-utils/bin/awk -> busybox
```
