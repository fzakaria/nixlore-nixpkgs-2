From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] musl: 1.2.3 -> 1.2.5
Date: Tue, 02 May 2023 08:58:32 +0000
Message-ID: <229439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a packaging perspective, this is the most important thing about this upgrade:

> Users who build applications from source against musl should be aware: 1.2.4 deprecates the "LFS64" interfaces, which were provided via macros (causing lots of frustration by breaking things; thus the motivation to get rid of them).
>
> Builds which break can be fixed for now by adding -D_LARGEFILE64_SOURCE to CFLAGS, but this too will be dropped in a later version.

[Source](https://fosstodon.org/@musl/110297136732196345)

I think we should see which packages are affected, and give it some reasonable amount of time for them to be fixed, because I don't think it's going to always be as simple as modifying CFLAGS — what do we do for rustc, for example?

We also have some work ahead of us to even identify broken packages.  I've done some test builds of the Spectrum live image, which heavily uses musl, to identify a few regressions, but since we don't have Hydra for musl, we're going to need people who use musl in Nixpkgs to do their own test builds to check whether any of the packages they care about are affected.  If you do so, add any more broken packages to the list in this post (or comment if you lack permissions).

- [x] LLVM #229442
- [x] libselinux https://github.com/NixOS/nixpkgs/pull/287471
- [x] acl #229440
- [x] xorg.libpciaccess #229441
- [x] rustc (and cross-compiled programs that use non-musl build rustc) #259989
- [x] gperftools https://github.com/NixOS/nixpkgs/pull/253556
- [x] gdb #229673
- [x] doxygen https://github.com/NixOS/nixpkgs/pull/292630
- [x] libredirect https://github.com/NixOS/nixpkgs/pull/292616
- [x] numactl https://github.com/NixOS/nixpkgs/pull/281724
- [x] autogen https://github.com/NixOS/nixpkgs/pull/292617
- [x] libeatmydata https://github.com/stewartsmith/libeatmydata/pull/36 https://github.com/NixOS/nixpkgs/pull/324772
- [x] bpftools
- [x] libbpf
- [x] gst_all_1.gstreamer
- [x] meson https://github.com/NixOS/nixpkgs/pull/298047
- [x] elfutils https://github.com/NixOS/nixpkgs/pull/293517
- [x] yara https://github.com/NixOS/nixpkgs/pull/306531
- [x] directfb https://github.com/NixOS/nixpkgs/pull/309583
- [x] systemd #311995
- [x] gpgme ([Alpine patch](https://git.alpinelinux.org/aports/plain/community/gpgme/lfs64.patch?id=13ae3e5ff505861073a345e579a3362214265581)) ([Proposed upstream patch](https://dev.gnupg.org/D600)) https://github.com/NixOS/nixpkgs/pull/324771
- [x] mblaze https://github.com/NixOS/nixpkgs/pull/306517
- [x] f2fs-tools https://github.com/NixOS/nixpkgs/pull/306514
- [x] ocamlPackages.uring https://github.com/NixOS/nixpkgs/pull/307693
- [x] wgautomesh https://github.com/NixOS/nixpkgs/pull/321524
- [x] libfaketime https://github.com/NixOS/nixpkgs/pull/313663
- [x] aemu https://android-review.googlesource.com/c/platform/hardware/google/aemu/+/3105640/1, https://cyberchaos.dev/yuka/nixpkgs/-/commit/5e94b5a82ecbfcefd60c5f8f21d98ba7361eeac2 https://github.com/NixOS/nixpkgs/pull/330609
- [x] e2fsprogs ([Alpine patch](https://git.alpinelinux.org/aports/tree/main/e2fsprogs/lfs64.patch)) ([Upstream patch](https://github.com/tytso/e2fsprogs/commit/24181bb25e52fdecadbc7e434834e6ece85ff932)) https://github.com/NixOS/nixpkgs/pull/313657
- [x] ~fuse2  (issue in fuse headers manifests in e2fsprogs after updating) ([Void patch](https://github.com/void-linux/void-packages/blob/master/srcpkgs/fuse/patches/fuse-headers.patch))~ no other package seems to have that problem, and e2fsprogs is fixed now.
- [x] mdadm ([Alpine patch](https://git.alpinelinux.org/aports/tree/main/mdadm/lfs64.patch)) ([Proposed upstream patch](https://lore.kernel.org/linux-raid/20240220165158.3521874-1-raj.khem@gmail.com/)) https://github.com/NixOS/nixpkgs/pull/313936
- [x] xfsprogs https://termbin.com/8vdm #304745  
- [x] multipath-tools https://github.com/NixOS/nixpkgs/pull/313682
- [x] kmod https://github.com/NixOS/nixpkgs/pull/322720
- [x] mumble https://github.com/NixOS/nixpkgs/pull/322756
- [ ] anything that uses protobuf 21, (wontfix, mark as broken: https://cyberchaos.dev/yuka/nixpkgs/-/commit/37d0ec2c0a91314de3177ab1a9ce838693b020a0) https://github.com/NixOS/nixpkgs/pull/339631
- [x] nfs-utils (https://github.com/NixOS/nixpkgs/pull/278160, https://cyberchaos.dev/yuka/nixpkgs/-/commit/c53c94dbe882936eeb2956d6f5655540cc1debe4)
- [x] openjdk17 (https://github.com/NixOS/nixpkgs/pull/327135, https://cyberchaos.dev/yuka/nixpkgs/-/commit/0f58ffa8cf636cece3079b68eebf2c5082a50f01)
- [x] gn https://github.com/NixOS/nixpkgs/pull/339794
- [x] intel-gpu-tools https://github.com/NixOS/nixpkgs/pull/341576
- [x] catfs https://github.com/NixOS/nixpkgs/pull/325088

### New! with GCC 14

- [x] attr https://github.com/NixOS/nixpkgs/pull/342008
- [x] bluez https://github.com/NixOS/nixpkgs/pull/342281
- [x] elogind https://github.com/NixOS/nixpkgs/pull/342236
- [x] kexec-tools https://github.com/NixOS/nixpkgs/pull/342004
- [x] libapparmor https://github.com/NixOS/nixpkgs/pull/342013
- [x] util-linux https://github.com/NixOS/nixpkgs/pull/342019
- [x] iproute2 https://github.com/NixOS/nixpkgs/pull/342002

Where we can fix things without breaking things for musl 1.2.3, let's apply those fixes in separate PRs, so the work can be more easily spread out, and avoid this one becoming intimidatingly huge.

## Resources

- [Alpine Linux's fixes](https://git.alpinelinux.org/aports/log/?qt=grep&q=lfs64)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229439
base-commit: 268e48341280b2d7efa1549ea15302dadb92bb1c
