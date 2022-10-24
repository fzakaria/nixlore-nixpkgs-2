From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bees not building
Date: Mon, 24 Oct 2022 00:20:45 +0000
Message-ID: <197463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197463
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Bees is not building with this error:
```bash
g++ -Wall -Wextra -Werror -O3 -I../include -D_FILE_OFFSET_BITS=64 -std=c++11 -Wold-style-cast  -o error.o -c error.cc
g++ -Wall -Wextra -Werror -O3 -I../include -D_FILE_OFFSET_BITS=64 -std=c++11 -Wold-style-cast  -o extentwalker.o -c extentwalker.cc
In file included from ../include/crucible/btrfs.h:17,
                 from ../include/crucible/fs.h:11,
                 from extentwalker.cc:5:
/nix/store/s0bilv45smda8ys10rdwawbks8ma3j3y-linux-headers-6.0/include/linux/btrfs.h:633:45: error: flexible array member 'btrfs_ioctl_same_args::info' not at end of 'struct crucible::BtrfsExtentSame'
  633 |         struct btrfs_ioctl_same_extent_info info[];
      |                                             ^~~~
In file included from extentwalker.cc:5:
../include/crucible/fs.h:40:21: note: next member 'int crucible::BtrfsExtentSame::m_fd' declared here
   40 |                 int m_fd;
      |                     ^~~~
../include/crucible/fs.h:34:16: note: in the definition of 'struct crucible::BtrfsExtentSame'
   34 |         struct BtrfsExtentSame : public btrfs_ioctl_same_args {
      |                ^~~~~~~~~~~~~~~
In file included from ../include/crucible/btrfs.h:17,
                 from ../include/crucible/fs.h:11,
                 from extentwalker.cc:5:
/nix/store/s0bilv45smda8ys10rdwawbks8ma3j3y-linux-headers-6.0/include/linux/btrfs.h:653:17: error: flexible array member 'btrfs_data_container::val' not at end of 'struct crucible::BtrfsDataContainer'
  653 |         __u64   val[];          /* out */
      |                 ^~~
In file included from extentwalker.cc:5:
../include/crucible/fs.h:66:33: note: next member 'std::vector<unsigned char> crucible::BtrfsDataContainer::m_data' declared here
   66 |                 vector<uint8_t> m_data;
      |                                 ^~~~~~
../include/crucible/fs.h:56:16: note: in the definition of 'struct crucible::BtrfsDataContainer'
   56 |         struct BtrfsDataContainer : public btrfs_data_container {
      |                ^~~~~~~~~~~~~~~~~~
In file included from ../include/crucible/fs.h:14,
                 from extentwalker.cc:5:
/nix/store/s0bilv45smda8ys10rdwawbks8ma3j3y-linux-headers-6.0/include/linux/fiemap.h:37:30: error: flexible array member 'fiemap::fm_extents' not at end of 'struct crucible::Fiemap'
   37 |         struct fiemap_extent fm_extents[]; /* array of mapped extents (out) */
      |                              ^~~~~~~~~~
In file included from extentwalker.cc:5:
../include/crucible/fs.h:151:38: note: next member 'std::vector<crucible::FiemapExtent> crucible::Fiemap::m_extents' declared here
  151 |                 vector<FiemapExtent> m_extents;
      |                                      ^~~~~~~~~
../include/crucible/fs.h:144:16: note: in the definition of 'struct crucible::Fiemap'
  144 |         struct Fiemap : public fiemap {
      |                ^~~~~~
make[1]: *** [Makefile:48: extentwalker.o] Error 1
make[1]: Leaving directory '/build/source/lib'
make: *** [Makefile:34: lib] Error 2
```
### Steps To Reproduce
Steps to reproduce the behavior:
1.Update nixos-unstable to this commit [95aeaf83c247](https://github.com/NixOS/nixpkgs/commit/95aeaf83c247b8f5aa561684317ecd860476fcd6)
2. Try to switch to this version

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@chaduffy @ElXreno

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.2, NixOS, 22.11 (Raccoon), 22.11.20221021.301aada`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197463
