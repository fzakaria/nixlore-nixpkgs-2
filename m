From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netatalk is broken on staging-next
Date: Mon, 22 Nov 2021 17:26:41 +0000
Message-ID: <147022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147022
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@nas:/etc/nixos]# cd /etc/nixos && sudo nix flake lock --update-input nixpkgs --update-input home-manager && sudo nixos-rebuild switch --upgrade
unpacking channels...
building the system configuration...
error: builder for '/nix/store/8nbs9sm8w7wfqiff3g0mi6zsmdgwfvzx-python2.7-dbus-python-1.2.18.drv' failed with exit code 1;
last 10 log lines:
> checking dynamic linker characteristics... GNU/Linux ld.so
> checking how to hardcode library paths into programs... immediate
> checking whether stripping libraries is possible... yes
> checking if libtool supports shared libraries... yes
> checking whether to build shared libraries... yes
> checking whether to build static libraries... no
> checking for inline... inline
> checking for gawk... (cached) gawk
> checking for python3... no
> configure: error: Cannot find python3 in your system path
For full logs, run 'nix log /nix/store/8nbs9sm8w7wfqiff3g0mi6zsmdgwfvzx-python2.7-dbus-python-1.2.18.drv'.
error: 1 dependencies of derivation '/nix/store/hvz49j04s4ikxr1b4lx66sfg80zb0329-netatalk-3.1.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9vm1c797i6kiara494j9gmz7cdinx8p4-unit-netatalk.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/88iyr14k0fx3gja6kkass6qfhy2zw776-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7mnnjj7mdxhf3xmakhjxdj42rllv42dk-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mlrn4m3p94ps22gyibam1daqjcpwsd0v-nixos-system-nas-21.11.20211122.9e1911e.drv' failed to build
```

It's odd that a `python2.7` package is checking for `python3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147022
