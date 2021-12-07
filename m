From: "ebauger" <ebauger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage on macOS
Date: Tue, 07 Dec 2021 15:31:14 +0000
Message-ID: <132492.c988035573@nixpkgs.nixlore.dev>
In-Reply-To: <132492@nixpkgs.nixlore.dev>
References: <132492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132492#issuecomment-988035573
X-GitHub-Login: ebauger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer : I'm totally new on the ecosystem of nix and I'm reopening this topic.

I want to build a docker image with nix-build and I run with **podman 3.4.2** (I tested podman with pulled images from docker hub and it works on aarch64-darwin ✅)

### My build system type
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-22.05pre336106.02336c5c5f7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### hello.nix
```
{
    pkgs ? (import <nixpkgs> {}).pkgsCross.aarch64-darwin
}:

pkgs.dockerTools.buildImage {
  name = "hello";
  tag = "latest";
  created = "now";
  contents = pkgs.hello;

  config.Cmd = [ "/bin/hello" ];
}
```
### Build error
```
> nx-build hello.nix
these 27 derivations will be built:
  /nix/store/x804sy92rgif5f5c66csxhbmnc4y1102-developer_cmds-62.drv
  /nix/store/p465b21dh7rs7rms080zshinnhp74rsi-Librpcsvc-26.drv
  /nix/store/ja68i8m60qxc33hh4azg1r2p2jcvmjlp-system_cmds-550.6.drv
  /nix/store/kfjrdwd8nscl911va56p7rqws76l3sm4-sysctl-system_cmds-550.6.drv
  /nix/store/06gkw4qvqsmb0k03rdx57yg97ya0mfcm-procps-1003.1-2008.drv
  /nix/store/8jn2j6fqv7s54z5wikj02gadkbmvg9mq-stdenv-darwin.drv
  /nix/store/dlsfiav6sbh5s0frysndlb4r8nlcyvc6-bash-5.1-p12-aarch64-apple-darwin.drv
  /nix/store/0pnfm4bz5fndbrdzd78b65rwx490ahcv-xcode-select.drv
  /nix/store/3nz8gywjfshhnj0m86kz0a12223mg0wf-hook.drv
  /nix/store/p025smryzcyl3gckslxqvp5d1adpk5dp-nss-cacert-certdata-aarch64-apple-darwin-3.71.drv
  /nix/store/683f7c0p514gfnb888cshvh03n3l1fz9-nss-cacert-aarch64-apple-darwin-3.71.drv
  /nix/store/9w548f180vib3q2y079mffb9l3g6bsmh-tzdata-aarch64-apple-darwin-2021c.drv
  /nix/store/l8hkwcdjmcy19wakag95lsia8wzs674j-xcrun.drv
  /nix/store/dbd5hk788wcfgvi2m3r7yz7zgs3j6qmc-zlib-1.2.11-aarch64-apple-darwin.drv
  /nix/store/6ni1dfhrxrq323va7h33n7d0wfhwwafz-libpng-apng-1.6.37-aarch64-apple-darwin.drv
  /nix/store/n3934lwax838ccrrr9c0xy2zbgc93jbi-libiconv-aarch64-apple-darwin-50.drv
  /nix/store/gknv5p0r625nq636dzl7dryjchff6c1s-libxml2-aarch64-apple-darwin-2.9.12.drv
  /nix/store/pb05vprv9xq0id869wqhyhmj1jgqhp3d-xcbuild-aarch64-apple-darwin-0.1.2-pre.drv
  /nix/store/g7pi34vq9hzz6kiryjqx8qqcdm6lrfpn-xcodebuild-0.1.2-pre.drv
  /nix/store/ky5mzyv0r899aqd4aisbw4hxv6g1bcww-pcre-8.44-aarch64-apple-darwin.drv
  /nix/store/5yjs5j8d2yfis0m0945dsll9759iiimb-go-aarch64-apple-darwin-1.16.10.drv
  /nix/store/a8gj2n4myhygr7dgkf887asn19mqy66m-hello-aarch64-apple-darwin-2.10.drv
  /nix/store/zjm0dv2c6zbi5w47a6sjjdg9lp736r9h-go-1.16.10.drv
  /nix/store/csyv23h7p46xi5iqx18fdnfhyxw42dgv-tarsum-aarch64-apple-darwin.drv
  /nix/store/izhkd5f9n5lh6j33c0q6rn07ypzgl6cf-docker-layer-hello.drv
  /nix/store/vgfs9hqd5ai6hqwjfp94zbp4h9dya7sq-runtime-deps.drv
  /nix/store/dg7d3wx02ncx6kxmvxymbkhir6qqin29-docker-image-hello.tar.gz.drv
building '/nix/store/zjm0dv2c6zbi5w47a6sjjdg9lp736r9h-go-1.16.10.drv'...
unpacking sources
unpacking source archive /nix/store/ig3vg76mxw49ijfk1p60lcw0808jm5za-go1.16.10.src.tar.gz
source root is go
setting SOURCE_DATE_EPOCH to timestamp 1636034467 of file go/VERSION
patching sources
patching script interpreter paths in ./
./misc/wasm/go_js_wasm_exec: interpreter directive changed from "#!/bin/bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./misc/ios/clangwrap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/sh"
./misc/cgo/fortran/test.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./misc/arm/a: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./lib/time/update.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/run.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/cmd/go/testdata/failssh/ssh: interpreter directive changed from "#!/bin/sh" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/sh"
./src/cmd/go/mkalldocs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/cmd/compile/internal/ssa/gen/cover.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/all.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/clean.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/bootstrap.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/net/http/cgi/testdata/test.cgi: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/regexp/syntax/make_perl_groups.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/race.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/internal/trace/mkcanned.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/buildall.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/make.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/syscall/mksysctl_openbsd.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksysnum_dragonfly.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksysnum_linux.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksysnum_freebsd.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksyscall_libc.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mkall.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/syscall/mkerrors.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash"
./src/syscall/mksysnum_openbsd.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksysnum_netbsd.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
./src/syscall/mksysnum_plan9.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/sh"
./src/syscall/mksyscall.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/gxbw4cfxwj53mfzcc0hxf1yp3nj4y039-perl-5.34.0/bin/perl"
substituteStream(): WARNING: pattern 'sysctl machdep.cpu.extfeatures | grep -qv EM64T' doesn't match anything in file 'src/race.bash'
applying patch /nix/store/x48d0s4gns4jrck6qkwrpqn7nh9ygpx6-remove-tools-1.11.patch
patching file src/go/build/build.go
Hunk #1 succeeded at 1967 (offset 259 lines).
patching file src/runtime/extern.go
Hunk #1 succeeded at 240 (offset 11 lines).
applying patch /nix/store/1wxnz5npl05sahb5iv5q4azg2rk59kz5-ssl-cert-file-1.16.patch
patching file src/crypto/x509/root.go
Hunk #1 succeeded at 10 with fuzz 2 (offset 4 lines).
Hunk #2 succeeded at 28 (offset 4 lines).
applying patch /nix/store/hyif3rqf4kgbzbqkrv3bjspn0r8s5pl6-remove-test-pie-1.15.patch
patching file src/cmd/dist/test.go
Hunk #1 succeeded at 602 (offset 18 lines).
applying patch /nix/store/39bjxj20rygi2zlx6zscv38jxh2k7nkl-creds-test.patch
patching file src/syscall/creds_test.go
applying patch /nix/store/bb1yc64b2c5pdnd2bgfzxccvzh0svz9f-go-1.9-skip-flaky-19608.patch
patching file src/net/http/serve_test.go
Hunk #1 succeeded at 5711 with fuzz 1 (offset 350 lines).
applying patch /nix/store/fd7qxbzzcbp02xn1dwkd7pj22mcsx13l-go-1.9-skip-flaky-20072.patch
patching file src/sync/waitgroup_test.go
Hunk #2 succeeded at 89 (offset 15 lines).
applying patch /nix/store/4vqgx07v9xywvmgmdzk87561y734vm8n-skip-external-network-tests-1.16.patch
patching file src/internal/testenv/testenv.go
patching file src/net/dial_test.go
applying patch /nix/store/hm2jzy93m5sl48alp2dhklz2b592dn9b-skip-nohup-tests.patch
patching file src/os/signal/signal_test.go
Hunk #1 succeeded at 278 (offset 61 lines).
Hunk #2 succeeded at 397 with fuzz 2 (offset 89 lines).
applying patch /nix/store/92qy0wn9289a1id4c5byc2mqc6v6xas2-skip-cgo-tests-1.15.patch
patching file src/cmd/dist/test.go
Hunk #1 succeeded at 1138 with fuzz 1 (offset 2 lines).
applying patch /nix/store/1cwv8hmzzn9s9b7rcvpymk6z6gm0c64p-go_no_vendor_checks-1.16.patch
patching file src/cmd/go/internal/modload/vendor.go
applying patch /nix/store/amwcfcjv3bnmrfnfchhf8n60f93irkr9-skip-test-extra-files-on-386-1.14.patch
patching file src/os/exec/exec_test.go
Hunk #1 succeeded at 612 (offset -15 lines).
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) 256
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 8176
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 2666
virtual memory              (kbytes, -v) unlimited
building
no Makefile, doing nothing
Building Go cmd/dist using /nix/store/mh5xf6vb27sv7l69k029x71qaq8mlssx-go-bootstrap/share/go. (go1.16 darwin/arm64)
Building Go toolchain1 using /nix/store/mh5xf6vb27sv7l69k029x71qaq8mlssx-go-bootstrap/share/go.
Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
Building Go toolchain2 using go_bootstrap and Go toolchain1.
Building Go toolchain3 using go_bootstrap and Go toolchain2.
Building packages and commands for darwin/arm64.
# runtime/cgo
ld: warning: directory not found for option '-L/nix/store/jn9mxhg48zg6npwffsa08mxzf0wb2a8s-clang-11.1.0-lib/aarch64-apple-darwin/lib'
libc++abi: terminating with uncaught exception of type std::runtime_error: Failed to spawn codesign_allocate: No such file or directory
/nix/store/g674g9aipcjzac74py8dxpyrzv9xbzb3-post-link-sign-hook: line 2: 33844 Abort trap: 6           CODESIGN_ALLOCATE=aarch64-apple-darwin-codesign_allocate /nix/store/gx4k0kfy8s4hnmsnyxw9bvxvl1bz767a-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
go tool dist: FAILED: /private/tmp/nix-build-go-1.16.10.drv-0/go/pkg/tool/darwin_arm64/go_bootstrap install -gcflags=all= -ldflags=all= std cmd: exit status 2
error: builder for '/nix/store/zjm0dv2c6zbi5w47a6sjjdg9lp736r9h-go-1.16.10.drv' failed with exit code 2;
       last 10 log lines:
       > Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
       > Building Go toolchain2 using go_bootstrap and Go toolchain1.
       > Building Go toolchain3 using go_bootstrap and Go toolchain2.
       > Building packages and commands for darwin/arm64.
       > # runtime/cgo
       > ld: warning: directory not found for option '-L/nix/store/jn9mxhg48zg6npwffsa08mxzf0wb2a8s-clang-11.1.0-lib/aarch64-apple-darwin/lib'
       > libc++abi: terminating with uncaught exception of type std::runtime_error: Failed to spawn codesign_allocate: No such file or directory
       > /nix/store/g674g9aipcjzac74py8dxpyrzv9xbzb3-post-link-sign-hook: line 2: 33844 Abort trap: 6           CODESIGN_ALLOCATE=aarch64-apple-darwin-codesign_allocate /nix/store/gx4k0kfy8s4hnmsnyxw9bvxvl1bz767a-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
       > clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
       > go tool dist: FAILED: /private/tmp/nix-build-go-1.16.10.drv-0/go/pkg/tool/darwin_arm64/go_bootstrap install -gcflags=all= -ldflags=all= std cmd: exit status 2
       For full logs, run 'nix log /nix/store/zjm0dv2c6zbi5w47a6sjjdg9lp736r9h-go-1.16.10.drv'.
error: 1 dependencies of derivation '/nix/store/csyv23h7p46xi5iqx18fdnfhyxw42dgv-tarsum-aarch64-apple-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izhkd5f9n5lh6j33c0q6rn07ypzgl6cf-docker-layer-hello.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dg7d3wx02ncx6kxmvxymbkhir6qqin29-docker-image-hello.tar.gz.drv' failed to build
```
**Note**: I try with the `nix-build hello.nix --extra-experimental-features nix-command` look like the same log errors. Maybe I misuse the flag for the command look relate only on the [nix](https://nixos.wiki/wiki/Nix_command) command.

Thank you @domenkozar for the documentation.
