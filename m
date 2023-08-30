From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and thunderbird can't load libcanberra at runtime
Date: Wed, 30 Aug 2023 08:51:07 +0000
Message-ID: <149672.c1698759014@nixpkgs.nixlore.dev>
In-Reply-To: <149672@nixpkgs.nixlore.dev>
References: <149672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149672#issuecomment-1698759014
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug still exists. Is there any idea?

```
~  strace -f thunderbird 2>&1 | grep libcanberra.so 
[pid 140310] openat(AT_FDCWD, "/nix/store/sabybrrms75zv55a3nx2qsfyp9h5jbr3-systemd-253.6/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/rnsy67n6iv0r34bq5i0sakc3wh6400ks-libva-2.19.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/dpzzw3ysxmxbiif21qjwk1hmpygniaf5-mesa-23.1.5/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/5hh1393al6va75467x2pk0ssp4mc0ly8-libnotify-0.8.2/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/04blpjij3gj37zx0vhxg1nd2qnxiw7k4-libXScrnSaver-1.2.4/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/xm2565ghjnvwdbnnah7gf5idlpc17f7g-cups-2.4.6-lib/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/h9sd9g0ky2l41cwpm6h2gf5zqjihd9gk-pciutils-3.10.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/52n6nqnj88nzf6wpwnv7v33jir8bbwbj-ffmpeg-5.1.3-lib/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/qin0j09g3xqyd7gp3vpdcv3j5r4bk0dm-libkrb5-1.20.1/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/dpg100y5w38ap2lg0icf63cj8kghyry2-libglvnd-1.6.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/zbkwxpkjrc1by3glz0002gcrq8vzw8n1-libpulseaudio-16.1/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/sfpk1p4sknqnhlfdlv13kzpvhlwjia16-alsa-lib-1.2.9/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/gpdsl22prl6pxv2wx4n4c3ajxzxvq3rq-sndio-1.9.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/8fi5v7ykn7hlisac7dg97cdhdzi17va3-libjack2-1.9.19/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/093gnm0ibsdq44n5ny80p4lm03fwi8n3-opensc-0.23.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/nkyx8ahgsb0yvkr5gag1rm8bhrawrz1v-gpgme-1.21.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/8blffi78wa4dhmjh5pk5m7a5bak99yxk-pipewire-0.3.77-jack/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/vq3sdi8l15rzfl5zvmwpafrzis4sm6xf-glibc-2.37-8/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/vq3sdi8l15rzfl5zvmwpafrzis4sm6xf-glibc-2.37-8/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 140310] openat(AT_FDCWD, "/nix/store/k8mr1bk29myawdipglsyl0jxwl7wjfg7-xgcc-12.3.0-libgcc/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
