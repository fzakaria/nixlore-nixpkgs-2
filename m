From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: re-enable stack protection
Date: Fri, 26 Feb 2021 07:28:01 +0000
Message-ID: <112881.c786466204@nixpkgs.nixlore.dev>
In-Reply-To: <112881@nixpkgs.nixlore.dev>
References: <112881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112881#issuecomment-786466204
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112881` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  23 packages failed to build:

- aqemu
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_10.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

  20 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- open-watcom-bin
- out-of-tree
- python37Packages.cot
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- solo5
- vagrant

Some notes:

- Xen appears to be broken: https://github.com/NixOS/nixpkgs/issues/108479
- Not sure about virtualbox, I can't seem to find anything in the issue tracker
- Cot test fails due to `DeprecationWarning`, unrelated
- aqemu build error -> seems unrelated

Excerpt from the virtualboxHeadless build log:
```
The failing command:
$(QUIET)$(REDIRECT) -wo $@ -- $(SED) -f $< $(filter %.h,$^)
kmk: *** Deleting file '/build/VirtualBox-6.1.18/out/linux.amd64/release/obj/Runtime/errmsgdata.h'
kBuild: Generating /build/VirtualBox-6.1.18/out/linux.amd64/release/obj/Runtime/errmsgdata.h
kmk: *** [/build/VirtualBox-6.1.18/src/VBox/Runtime/Makefile.kmk:3663: /build/VirtualBox-6.1.18/out/linux.amd64/release/obj/Runtime/errmsgdata.h] Segmentation fault
```
Excerpt from the aqemu build log (seems like a missing include):
```
/build/source/src/docopt/docopt_value.h:267:16: error: 'runtime_error' is not a member of 'std'
  267 |     throw std::runtime_error( str + " contains non-numeric characters.");
      |                ^~~~~~~~~~~~~
In file included from /build/source/src/docopt/docopt.cpp:9:
/build/source/src/docopt/docopt.h: At global scope:
/build/source/src/docopt/docopt.h:21:50: error: expected class-name before '{' token
   21 |  struct DocoptLanguageError : std::runtime_error { using runtime_error::runtime_error; };
      |                                                  ^
/build/source/src/docopt/docopt.h:21:58: error: 'runtime_error' has not been declared
   21 |  struct DocoptLanguageError : std::runtime_error { using runtime_error::runtime_error; };
      |                                                          ^~~~~~~~~~~~~
/build/source/src/docopt/docopt.h:24:50: error: expected class-name before '{' token
   24 |  struct DocoptArgumentError : std::runtime_error { using runtime_error::runtime_error; };
```
Building with `merge` gives the same results.
