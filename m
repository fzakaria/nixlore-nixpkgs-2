From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Properly disable zfs by default
Date: Thu, 21 Jan 2021 17:49:04 +0000
Message-ID: <99386.c764825071@nixpkgs.nixlore.dev>
In-Reply-To: <99386@nixpkgs.nixlore.dev>
References: <99386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-764825071
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit: disregard, seems to work now**

For master `nix-build nixos/tests/installer.nix -A zfsroot` works. But for this branch I get:
```
machine # building '/nix/store/7x9q5qdd27aljvvrnrvabb6h6b0sh082-01-fix-ftbfs-with-glibc-2.28.patch.drv'...
machine # building '/nix/store/f450ks5xaq790h43nc5r78x69cr4721q-Make-build-reproducible.patch.drv'...
machine # warning: unable to download 'https://sources.debian.org/data/main/m/m4/1.4.18-2/debian/patches/01-fix-ftbfs-with-glibc-2.28.patch': Couldn't resolve host name (6); retrying in 254 ms
machine # warning: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6); retrying in 311 ms
machine # warning: unable to download 'https://sources.debian.org/data/main/m/m4/1.4.18-2/debian/patches/01-fix-ftbfs-with-glibc-2.28.patch': Couldn't resolve host name (6); retrying in 638 ms
machine # warning: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6); retrying in 502 ms
machine # warning: unable to download 'https://sources.debian.org/data/main/m/m4/1.4.18-2/debian/patches/01-fix-ftbfs-with-glibc-2.28.patch': Couldn't resolve host name (6); retrying in 1316 ms
machine # warning: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6); retrying in 1202 ms
machine # building '/nix/store/hd3ajzairvilig9hqgwqsj1s34q01n1w-binutils-2.35.1.tar.bz2.drv'...
machine # warning: unable to download 'https://ftpmirror.gnu.org/binutils/binutils-2.35.1.tar.bz2': Couldn't resolve host name (6); retrying in 315 ms
machine # warning: unable to download 'https://ftpmirror.gnu.org/binutils/binutils-2.35.1.tar.bz2': Couldn't resolve host name (6); retrying in 556 ms
machine # warning: unable to download 'https://ftpmirror.gnu.org/binutils/binutils-2.35.1.tar.bz2': Couldn't resolve host name (6); retrying in 1167 ms
machine # warning: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6); retrying in 2726 ms
machine # warning: unable to download 'https://sources.debian.org/data/main/m/m4/1.4.18-2/debian/patches/01-fix-ftbfs-with-glibc-2.28.patch': Couldn't resolve host name (6); retrying in 2187 ms
machine # warning: unable to download 'https://ftpmirror.gnu.org/binutils/binutils-2.35.1.tar.bz2': Couldn't resolve host name (6); retrying in 2823 ms
machine # error: unable to download 'https://sources.debian.org/data/main/m/m4/1.4.18-2/debian/patches/01-fix-ftbfs-with-glibc-2.28.patch': Couldn't resolve host name (6)
machine # builder for '/nix/store/7x9q5qdd27aljvvrnrvabb6h6b0sh082-01-fix-ftbfs-with-glibc-2.28.patch.drv' failed with exit code 1
machine # building '/nix/store/48mv37cfqzvd7mkxxrbpnhxbxiya6lvz-bison-3.7.4.tar.gz.drv'...
machine # cannot build derivation '/nix/store/bvszilrldif93wy1n2b5r071idz1rbkb-gnum4-1.4.18.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/vwf2pbgh7msvcnij6vgb3mrxhjra12gp-bison-3.7.4.drv': 1 dependencies couldn't be built
machine # building '/nix/store/bzq60ip2z5xgi7jk6jgdw8cngfiwjrcm-bootstrap-tools.tar.xz.drv'...
machine # building '/nix/store/b7irlwi2wjlx5aj1dghx4c8k3ax6m56q-busybox.drv'...
machine # cannot build derivation '/nix/store/qgwrywx72yar31pvc89ismps616ibm5s-binutils-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/dlzzd2hd825z5knwgwssbmrm542bdk3h-binutils-wrapper-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/zz96apki8hdymhcnz2sil6h2dj9fqgbh-binutils-wrapper-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/hs70kvsdmqzncy455qhbfaz163sp1cfg-bootstrap-stage2-gcc-wrapper-.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/am3q328y7gim4sxq75q48g0dwbdllc62-bootstrap-stage3-gcc-wrapper-.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/bpwswn74z41p4r6cfpm5wl9q6dwpydi7-bootstrap-stage4-gcc-wrapper-10.2.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/fvcjc5mbh59vmii8m5il8kfnm3pvycsn-bootstrap-stage3-stdenv-linux.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/h9n889j8ca1vab7sss9dlffn2shiz02i-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
machine # building '/nix/store/fb6qw7y4vdxkg9r7gpx65s5336drm7kz-c-ares-1.17.1.tar.gz.drv'...
machine # cannot build derivation '/nix/store/5rybah46by287hykr0yhbgadhbx22gay-coreutils-8.32.drv': 1 dependencies couldn't be built
machine # building '/nix/store/1xbpafm4ya480h6hq0h3kr4rr72kdmmr-curl-7.74.0.tar.bz2.drv'...
machine # cannot build derivation '/nix/store/cdp3l3x1wbjrkhfdwqy0mgj8cn3vgvn0-zlib-1.2.11.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/c1m8nz3bwncc04mkyd61cwajihfwgq3s-curl-7.74.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/hbxfqsznxrvz1ylhf5vs98jxbv1n65y9-freetype-2.10.4.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/i9ij59imakrajg1g3li71z1isp9gwr3m-git-2.30.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/99aqb8ywpa63d8f95dsd5nls5xf3nk81-libfontenc-1.1.4.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/vxp0i9ni9gfszgpd4zflyv05lbsffdz7-mkfontscale-1.2.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/b868lksw92p11q58is56n2im1jqczwh4-python-2.7.18.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/5k8hwrycnaz4yp16d4086jsagikglnb4-grub-2.04.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/nbyar980c8cs26gy3ilzr0n3pv46siw3-grub-config.xml.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/ghgk0m1cwfcbzpa9y20lqaas25w3hysr-system-path.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/6i1w7j6y78hhalvdlph9b1xs3rggb512-nixos-system-nixos-21.03pre-git.drv': 1 dependencies couldn't be built
machine # error: build of '/nix/store/6i1w7j6y78hhalvdlph9b1xs3rggb512-nixos-system-nixos-21.03pre-git.drv' failed
machine: output: 
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
error: 
Traceback (most recent call last):
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 52, in <module>
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
cleaning up
killing machine (pid 10)
(0.00 seconds)
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/39rirp205qq4hvlb97049ggcj2c7clf7-vm-test-run-installer-zfs-root.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
      exec(tests, globals())
    File "<string>", line 1, in <module>
    File "<string>", line 52, in <module>
    File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
      raise Exception(
  Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
  cleaning up
  killing machine (pid 10)
  (0.00 seconds)
```
I assume this has nothing to do with this pull request but rather with the cache. What can I do about it?

Edit: After disabling the sandbox I got:
```
machine # building '/nix/store/bzq60ip2z5xgi7jk6jgdw8cngfiwjrcm-bootstrap-tools.tar.xz.drv'...
machine # error: unknown compression method 'x-gzip'
machine # builder for '/nix/store/48mv37cfqzvd7mkxxrbpnhxbxiya6lvz-bison-3.7.4.tar.gz.drv' failed with exit code 1
machine # cannot build derivation '/nix/store/vwf2pbgh7msvcnij6vgb3mrxhjra12gp-bison-3.7.4.drv': 1 dependencies couldn't be built
machine # building '/nix/store/b7irlwi2wjlx5aj1dghx4c8k3ax6m56q-busybox.drv'...
machine # building '/nix/store/fb6qw7y4vdxkg9r7gpx65s5336drm7kz-c-ares-1.17.1.tar.gz.drv'...
machine # cannot build derivation '/nix/store/qgwrywx72yar31pvc89ismps616ibm5s-binutils-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/dlzzd2hd825z5knwgwssbmrm542bdk3h-binutils-wrapper-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/zz96apki8hdymhcnz2sil6h2dj9fqgbh-binutils-wrapper-2.35.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/hs70kvsdmqzncy455qhbfaz163sp1cfg-bootstrap-stage2-gcc-wrapper-.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/am3q328y7gim4sxq75q48g0dwbdllc62-bootstrap-stage3-gcc-wrapper-.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/bpwswn74z41p4r6cfpm5wl9q6dwpydi7-bootstrap-stage4-gcc-wrapper-10.2.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/fvcjc5mbh59vmii8m5il8kfnm3pvycsn-bootstrap-stage3-stdenv-linux.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/h9n889j8ca1vab7sss9dlffn2shiz02i-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/5rybah46by287hykr0yhbgadhbx22gay-coreutils-8.32.drv': 1 dependencies couldn't be built
machine # building '/nix/store/1xbpafm4ya480h6hq0h3kr4rr72kdmmr-curl-7.74.0.tar.bz2.drv'...
machine # building '/nix/store/lkkzb8ybhp5jjgvb04b13n68i51lxwd9-keyutils-1.6.3.tar.gz.drv'...
machine # cannot build derivation '/nix/store/cdp3l3x1wbjrkhfdwqy0mgj8cn3vgvn0-zlib-1.2.11.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/c1m8nz3bwncc04mkyd61cwajihfwgq3s-curl-7.74.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/hbxfqsznxrvz1ylhf5vs98jxbv1n65y9-freetype-2.10.4.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/i9ij59imakrajg1g3li71z1isp9gwr3m-git-2.30.0.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/99aqb8ywpa63d8f95dsd5nls5xf3nk81-libfontenc-1.1.4.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/vxp0i9ni9gfszgpd4zflyv05lbsffdz7-mkfontscale-1.2.1.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/b868lksw92p11q58is56n2im1jqczwh4-python-2.7.18.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/5k8hwrycnaz4yp16d4086jsagikglnb4-grub-2.04.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/nbyar980c8cs26gy3ilzr0n3pv46siw3-grub-config.xml.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/ghgk0m1cwfcbzpa9y20lqaas25w3hysr-system-path.drv': 1 dependencies couldn't be built
machine # cannot build derivation '/nix/store/9yynx0wbgw28lw80vvlzh6b460p1mqjr-nixos-system-nixos-21.03pre-git.drv': 1 dependencies couldn't be built
machine # error: build of '/nix/store/9yynx0wbgw28lw80vvlzh6b460p1mqjr-nixos-system-nixos-21.03pre-git.drv' failed
machine: output: 
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
error: 
Traceback (most recent call last):
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 52, in <module>
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
cleaning up
killing machine (pid 2507)
(0.00 seconds)
error: --- Error ----------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/39rirp205qq4hvlb97049ggcj2c7clf7-vm-test-run-installer-zfs-root.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
      exec(tests, globals())
    File "<string>", line 1, in <module>
    File "<string>", line 52, in <module>
    File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
      raise Exception(
  Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
  cleaning up
  killing machine (pid 2507)
  (0.00 seconds)
```
which is referenced in https://github.com/NixOS/nix/issues/1568
