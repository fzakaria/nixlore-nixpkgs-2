From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox and thunderbird can't load libcanberra at runtime
Date: Wed, 08 Dec 2021 17:10:45 +0000
Message-ID: <149672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149672
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libcanberra is not included in `LD_LIBRARY_PATH` of thunderbird and firefox. This prevents both applications from playing gtk sounds (for instance when receiving an email on thunderbird).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Close any instance of firefox
2. `nix-shell -p firefox`
3. `strace -f firefox 2>&1 | grep libcanberra.so`

And in the output of strace you will see that firefox doesn't try to open the lib dir of libcanberra in the nix store. For instance on my system:
```
[pid 12474] openat(AT_FDCWD, "/nix/store/q0881awy50g4srnnwasci37y2jk5sf99-systemd-249.5/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/v8mybh6g0x135njcrd8m1ibqibvx2r6k-libva-2.13.0/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 12474] openat(AT_FDCWD, "/nix/store/ws9s478q7w6c1fyh09ip1191ih7mq30c-mesa-21.2.5/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/mlswpq2ncdzrh27x47ak25ww7ab261p8-libnotify-0.7.9/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/djw53db1dkw2i28rkk14p51z042zdm5f-libXScrnSaver-1.2.3/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/cnqkwkf85yzmk2s6dqvcdnxbp5swd9ws-cups-2.3.3op2-lib/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/y66lxrwwd456v49vkwyzy4sxb0jdy32f-pipewire-0.3.40-lib/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/6pnb66bszixqbq44v2f03nvb26m75j2w-ffmpeg-4.4.1/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/84k3qb7hpv231p52zmrsxd4x186vc0zm-libkrb5-1.18/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/ar18dm5xdnn9khdmi4g5s4sgmp563zg1-libglvnd-1.3.4/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/harb3r6gq8vazc1v87knqfnzij1cadwn-libpulseaudio-14.2/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/1h35ql1p654zrjnxzxkm7hfk08k58sp7-alsa-lib-1.2.5.1/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/haa4mnqsc0cmqs50ifr078wjfm7m4ifc-pipewire-0.3.40-jack/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 12474] openat(AT_FDCWD, "/nix/store/z56jcx3j1gfyk4sv7g8iaan0ssbdkhz1-glibc-2.33-56/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 12474] openat(AT_FDCWD, "/nix/store/z56jcx3j1gfyk4sv7g8iaan0ssbdkhz1-glibc-2.33-56/lib/libcanberra.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
```
### Expected behavior
libcanberra is supposed to be in the `LD_LIBRARY_PATH` of firefox and thunderbird wrappers.

### Additional context
AFAIU firefox and thunderbird open this library at runtime with dlopen and that's why it's not in the generated `LD_LIBRARY_PATH`.

### Notify maintainers

@eelco @lovesegfault @hexa @pierron @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/l8f22m6qjwc97id0czn3vmhvrdqw1cdf-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149672
