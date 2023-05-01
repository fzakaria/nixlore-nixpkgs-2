From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: petsc: quick tests failing
Date: Mon, 01 May 2023 17:40:25 +0000
Message-ID: <229328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229328
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of PETSc (3.17.4) in master and stable is broken due to make flags generation failure: for some reason `MAKEFLAGS` contains `w` as target (see hydra), no actual target with this name exists. It's fixed when building the most recent version (3.19.1), however the quick tests fail. The former behavior is observed for versions prior to 3.18.6. The quick tests also fail when building 3.19.1 with earlier Nixpkgs (specifically `f096b7122ab08e93c8b052c92461ca71b80c0cc8`).

`make check` logs:

```
Possible error running C/C++ src/snes/tutorials/ex19 with 1 MPI process
See https://petsc.org/release/faq/
[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery.
[1682932900.610088] [localhost:14256:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
[1682932900.611292] [localhost:14256:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
lid velocity = 0.0016, prandtl # = 1., grashof # = 1.
Number of SNES iterations = 2
Possible error running C/C++ src/snes/tutorials/ex19 with 2 MPI processes
See https://petsc.org/release/faq/
[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery.
[1682932901.979048] [localhost:14285:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
[1682932901.979135] [localhost:14286:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
[1682932901.981042] [localhost:14285:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
[1682932901.981050] [localhost:14286:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
lid velocity = 0.0016, prandtl # = 1., grashof # = 1.
Number of SNES iterations = 2
Possible error running Fortran example src/snes/tutorials/ex5f with 1 MPI process
See https://petsc.org/release/faq/
[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery.
[1682932904.458819] [localhost:14392:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
[1682932904.461244] [localhost:14392:0]       tcp_iface.c:837  UCX  ERROR opendir(/sys/class/net) failed: No such file or directory
Number of SNES iterations =     3
Completed test examples
```

References:

* https://hydra.nixos.org/build/212787208

Upstream issue: https://gitlab.com/petsc/petsc/-/issues/1386

@cburstedde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229328
