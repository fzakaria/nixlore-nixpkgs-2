From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv can't bootstrap on macOS 11.0 Big Sur
Date: Sun, 20 Dec 2020 19:45:41 +0000
Message-ID: <104580.c748652303@nixpkgs.nixlore.dev>
In-Reply-To: <104580@nixpkgs.nixlore.dev>
References: <104580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104580#issuecomment-748652303
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @LnL7, I've prepared a minimal `shell.nix` with a Poetry-based Python environment that showcases the problem I have: https://github.com/niteoweb/big-sur-poetry-test

Running `nix-shell` in this test repo:
* passes on Linux:  https://app.circleci.com/pipelines/github/niteoweb/big-sur-poetry-test/3/workflows/37c9b3ec-5d5d-4d60-b6f2-d007342e1c81/jobs/6
* passes on Catalina: https://app.circleci.com/pipelines/github/niteoweb/big-sur-poetry-test/4/workflows/e52f2f5f-66b9-4681-9d09-b91431fefaef/jobs/7
* fails on my local Big Sur: `configure: error: C compiler cannot create executables`

  full dump
```
➜  big-sur-poetry-test git:(main) ✗ nix-shell
these derivations will be built:
  /nix/store/20hcj04mgb8z8z13w2z810nrxrv6a0sd-coreutils-8.31.drv
  /nix/store/visd0f4x0dfrzh5pix31j4imzqi4yhv2-openssl-1.1.1i.drv
  /nix/store/4isfj8x4pjk9dars93y0hqjmwpinvj1p-nghttp2-1.41.0.drv
  /nix/store/v4qa1dm72qmfk1zz4yfjsakx3z8gg6q2-libssh2-1.9.0.drv
  /nix/store/56bl8il7kzh8qy5p7a5hn2d82pdaxpf8-curl-7.74.0.drv
  /nix/store/kdlaj6mzji9cpmqlh8pifk2jji6dh9zf-mirrors-list.drv
  /nix/store/cfamfb2j5np1dm2ql8rrydj3ifh5l8xp-psutil-5.8.0.tar.gz.drv
  /nix/store/di45klx5x9gg08qz7wlnrawgmim9r9hb-builder.pl.drv
  /nix/store/rlpg5rsdvdsmfyg416cc9pacrw0zvshs-python3.8-psutil-5.8.0.drv
  /nix/store/hxk1287cw4kriz692233mrjdffx62yn9-python3-3.8.5-env.drv
these paths will be fetched (57.45 MiB download, 193.07 MiB unpacked):
  /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools
  /nix/store/37izqb2hkl6hkkzmy1wavhksmidp0j68-openssl-1.1.1i
  /nix/store/4i4mbi6gyilm62vj0kxasy7cmw8c5dzg-bootstrap-stage3-binutils-wrapper-
  /nix/store/4lzc3ww4ychns7xdpx1almfmlzg5cv2n-expand-response-params
  /nix/store/5203gm0m1s3jk4nzr78w18i9hily5mvj-libxml2-2.9.10
  /nix/store/6p0fj0mf1mmcdl140p326m63drrq6ir5-pip-build-hook.sh
  /nix/store/79vvclchw1d1i4qa3zg6qyhvd3p8vp7l-libssh2-1.9.0
  /nix/store/7nik2w4x628l7m7jh9rzkkf4hhdnf3sm-hook
  /nix/store/7yjb5kcnlrha9cjp4q77qbzl46qd646c-fixup-hook.sh
  /nix/store/9h92gyn9a2d61yz1gvw8gx4nfqrjvx4x-swift-corefoundation
  /nix/store/a6gqbyaxzd91mz9snl5f83f55pij5qgh-stdenv-darwin
  /nix/store/aahj38cir7776m69k69ki4r6lfiwixb7-curl-7.74.0.tar.bz2
  /nix/store/arhdawk39c48pfh663wka9f301by4v0f-hook
  /nix/store/blv5xmwps8mmbbgd6wrcg8vlrlvp0adp-python-recompile-bytecode-hook
  /nix/store/bpzbb024gbi1arlxmc80rp7fvjdvkia3-libev-4.33
  /nix/store/c289f30an35yp2mj1b4i3ffhldfviy50-python-catch-conflicts-hook
  /nix/store/f18m26x5d7xywdx12ni631j79d5k1kjw-perl-5.32.0
  /nix/store/f3f6fzdi59rqrclnfik3vzq33i1an2x0-python3.8-setuptools_scm-4.1.2
  /nix/store/fmvjni9mbba8v2ixaxdz19fij8fbya1d-xz-5.2.5-bin
  /nix/store/fwq6c962lrnx8al2r9aqdqskprhqqvw5-nghttp2-1.41.0.tar.bz2
  /nix/store/gz5mznlkshaifgp4wwyip8dqy2jzdzwi-python-namespaces-hook.sh
  /nix/store/h3f0zl7zjgf9741alzm1cq75ma970rfm-pkg-config-0.29.2
  /nix/store/hik1ncyfcprr8108vba67myw18nhlxrs-openssl-1.1.1i.tar.gz
  /nix/store/i1hay70lgwydg7wwh6h6la4r3kis4k74-libkrb5-1.18
  /nix/store/iddks9pzzsvarxgs0g8s0lx55vxwhrf7-bootstrap-stage3-clang-wrapper-
  /nix/store/ixa7ljbrdv81qnxgxqwhd26vbfk65d4z-zlib-1.2.11
  /nix/store/kbp52dlzaxf3l2drhzk715y3cbh8jg4c-pkg-config-wrapper-0.29.2
  /nix/store/l32pamj51f1v6b6vmqd3rgmcpg2bnnbg-coreutils-8.31.tar.xz
  /nix/store/lcqp8qpz5l69v293yfwa2l910grdz1ij-python-imports-check-hook.sh
  /nix/store/li772ck934jsvqlnw6j765j57kf46z2m-c-ares-1.15.0
  /nix/store/md2gdihqwsyiyfvpvqs9q0xks20vw4di-ICU-osx-10.10.5
  /nix/store/mg8rm13dx2bl00nx9i43xzmfr5n81sf2-libssh2-1.9.0.tar.gz
  /nix/store/p7xympcmjynp7yjv82shbgyb5irg0a8m-nghttp2-1.41.0-lib
  /nix/store/pq30g5z5w49vjnagwd4xp4fmaw78b1k4-hook
  /nix/store/pyywr1521pp89a013qqcbi9p58s59v85-pip-install-hook
  /nix/store/q8rw9q2jsijh5413ja5krycqnfdf6q8f-hook
  /nix/store/rc8rva2adbgvgcjnzf4fbsjbjl604cwb-bootstrap-stage3-stdenv-darwin
  /nix/store/slh3ygpd3sm8ym8xxr5czzl69fh91kkj-python-remove-tests-dir-hook
  /nix/store/sw38s28vb8v7f8anm9hxr24idg9qpbdm-curl-7.74.0
  /nix/store/w2c46a7d928dn5av633dmg0k2lkghl3q-remove-path-dependencies.sh
  /nix/store/xp8vnq4v1dhx3xp2cajdx9kass3ap8lr-python-remove-bin-bytecode-hook
  /nix/store/xzx4za3j0vr4fs2282747p6ljhiw4wix-yj-4.0.0
  /nix/store/yq5lf5q6wd8x9yk4lhnra8ikw48d32dc-xz-5.2.5
copying path '/nix/store/q8rw9q2jsijh5413ja5krycqnfdf6q8f-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f18m26x5d7xywdx12ni631j79d5k1kjw-perl-5.32.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a6gqbyaxzd91mz9snl5f83f55pij5qgh-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/gz5mznlkshaifgp4wwyip8dqy2jzdzwi-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/7yjb5kcnlrha9cjp4q77qbzl46qd646c-fixup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xp8vnq4v1dhx3xp2cajdx9kass3ap8lr-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/slh3ygpd3sm8ym8xxr5czzl69fh91kkj-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xzx4za3j0vr4fs2282747p6ljhiw4wix-yj-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools' from 'https://cache.nixos.org'...
copying path '/nix/store/li772ck934jsvqlnw6j765j57kf46z2m-c-ares-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l32pamj51f1v6b6vmqd3rgmcpg2bnnbg-coreutils-8.31.tar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/aahj38cir7776m69k69ki4r6lfiwixb7-curl-7.74.0.tar.bz2' from 'https://cache.nixos.org'...
copying path '/nix/store/4lzc3ww4ychns7xdpx1almfmlzg5cv2n-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/arhdawk39c48pfh663wka9f301by4v0f-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pq30g5z5w49vjnagwd4xp4fmaw78b1k4-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/bpzbb024gbi1arlxmc80rp7fvjdvkia3-libev-4.33' from 'https://cache.nixos.org'...
copying path '/nix/store/7nik2w4x628l7m7jh9rzkkf4hhdnf3sm-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/mg8rm13dx2bl00nx9i43xzmfr5n81sf2-libssh2-1.9.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/fwq6c962lrnx8al2r9aqdqskprhqqvw5-nghttp2-1.41.0.tar.bz2' from 'https://cache.nixos.org'...
copying path '/nix/store/hik1ncyfcprr8108vba67myw18nhlxrs-openssl-1.1.1i.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/6p0fj0mf1mmcdl140p326m63drrq6ir5-pip-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/pyywr1521pp89a013qqcbi9p58s59v85-pip-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/h3f0zl7zjgf9741alzm1cq75ma970rfm-pkg-config-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c289f30an35yp2mj1b4i3ffhldfviy50-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/kbp52dlzaxf3l2drhzk715y3cbh8jg4c-pkg-config-wrapper-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lcqp8qpz5l69v293yfwa2l910grdz1ij-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/blv5xmwps8mmbbgd6wrcg8vlrlvp0adp-python-recompile-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/f3f6fzdi59rqrclnfik3vzq33i1an2x0-python3.8-setuptools_scm-4.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/w2c46a7d928dn5av633dmg0k2lkghl3q-remove-path-dependencies.sh' from 'https://cache.nixos.org'...
building '/nix/store/di45klx5x9gg08qz7wlnrawgmim9r9hb-builder.pl.drv'...
building '/nix/store/kdlaj6mzji9cpmqlh8pifk2jji6dh9zf-mirrors-list.drv'...
copying path '/nix/store/md2gdihqwsyiyfvpvqs9q0xks20vw4di-ICU-osx-10.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/4i4mbi6gyilm62vj0kxasy7cmw8c5dzg-bootstrap-stage3-binutils-wrapper-' from 'https://cache.nixos.org'...
copying path '/nix/store/i1hay70lgwydg7wwh6h6la4r3kis4k74-libkrb5-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/p7xympcmjynp7yjv82shbgyb5irg0a8m-nghttp2-1.41.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/37izqb2hkl6hkkzmy1wavhksmidp0j68-openssl-1.1.1i' from 'https://cache.nixos.org'...
copying path '/nix/store/yq5lf5q6wd8x9yk4lhnra8ikw48d32dc-xz-5.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ixa7ljbrdv81qnxgxqwhd26vbfk65d4z-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/fmvjni9mbba8v2ixaxdz19fij8fbya1d-xz-5.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/iddks9pzzsvarxgs0g8s0lx55vxwhrf7-bootstrap-stage3-clang-wrapper-' from 'https://cache.nixos.org'...
copying path '/nix/store/5203gm0m1s3jk4nzr78w18i9hily5mvj-libxml2-2.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/79vvclchw1d1i4qa3zg6qyhvd3p8vp7l-libssh2-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sw38s28vb8v7f8anm9hxr24idg9qpbdm-curl-7.74.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9h92gyn9a2d61yz1gvw8gx4nfqrjvx4x-swift-corefoundation' from 'https://cache.nixos.org'...
copying path '/nix/store/rc8rva2adbgvgcjnzf4fbsjbjl604cwb-bootstrap-stage3-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/20hcj04mgb8z8z13w2z810nrxrv6a0sd-coreutils-8.31.drv'...
unpacking sources
unpacking source archive /nix/store/l32pamj51f1v6b6vmqd3rgmcpg2bnnbg-coreutils-8.31.tar.xz
source root is coreutils-8.31
setting SOURCE_DATE_EPOCH to timestamp 1552262874 of file coreutils-8.31/doc/coreutils.info
patching sources
applying patch /nix/store/i9vf1pxv8kfihrpp9pcbis14y26wrdca-coreutils-8.31-android-cross.patch
patching file lib/strtod.c
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31 --bindir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/bin --sbindir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/sbin --includedir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/include --oldincludedir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/include --mandir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/share/man --infodir=/nix/store/6mrsgrhdv7s0f41g0gci69y5vc9k2ng5-coreutils-8.31-info/share/info --docdir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/share/doc/coreutils --libdir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/lib --libexecdir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/libexec --localedir=/nix/store/i5k8wzvhmmsmp5g4mcwyqvn1zszbva2f-coreutils-8.31/share/locale --with-packager=https://NixOS.org --enable-single-binary=symlinks
checking for a BSD-compatible install... /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for style of include used by make... GNU
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-coreutils-8.31.drv-0/coreutils-8.31':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/20hcj04mgb8z8z13w2z810nrxrv6a0sd-coreutils-8.31.drv' failed with exit code 77
cannot build derivation '/nix/store/visd0f4x0dfrzh5pix31j4imzqi4yhv2-openssl-1.1.1i.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/56bl8il7kzh8qy5p7a5hn2d82pdaxpf8-curl-7.74.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfamfb2j5np1dm2ql8rrydj3ifh5l8xp-psutil-5.8.0.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rlpg5rsdvdsmfyg416cc9pacrw0zvshs-python3.8-psutil-5.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hxk1287cw4kriz692233mrjdffx62yn9-python3-3.8.5-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hxk1287cw4kriz692233mrjdffx62yn9-python3-3.8.5-env.drv' failed
```
Should I move this to a new issue? If yes, to which repo, https://github.com/nixOS/nixpkgs, https://github.com/LnL7/nix-darwin or https://github.com/nix-community/poetry2nix?

Finally, thank you for all your hard work keeping Nix running on Macs!

**Update**: actually, let me test against master first
**Update2**: works with nixpkgs set to https://github.com/NixOS/nixpkgs/commit/e9158eca70ae59e73fae23be5d13d3fa0cfc78b4, sorry for the noise! (actually while I have your attention, how can I help getting the fixes backported to 20.09?
