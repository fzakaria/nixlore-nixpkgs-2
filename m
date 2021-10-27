From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Wed, 27 Oct 2021 22:36:48 +0000
Message-ID: <134758.c953360999@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-953360999
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally get this error on `aarch64-darwin`, but this may be due to having the sandbox enabled?

```
ERROR: /private/tmp/nix-build-bazel-3.7.2.drv-1/bazel_src/src/BUILD:11:9: Executing genrule //src:install_base_key-file_nojdk failed (Exit 126): bash failed: error executing command
  (cd /private/tmp/nix-build-bazel-3.7.2.drv-1/bazel_87rXB0xe/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/g9wj864wxn9b0gpaq3jlaj6016f82vxn-zip-3.0/bin:/nix/store/6vvgxll8rszf9gmfwrffpljx6ggjz2wf-python3-3.9.6/bin:/nix/store/mz4pp6mzzyjp1qdznzhkwm8qb4algk49-unzip-6.0/bin:/nix/store/jjv1km1xbm7djp5zhilri51bh968n4l4-which-2.21/bin:/nix/store/rmjms2lalf44vcq9xl2qb6wcgras4wqc-bash/bin:/nix/store/90fpiax2n5z2jama4nq6jb74aii0mn47-cctools-port-949.0.1/bin:/nix/store/fyrhb6z8jhq4cn1lyms8mv72ha86pr4a-clang-wrapper-11.1.0/bin:/nix/store/x932wm7dsmycayw4r2mx2sjdy4gdz1hp-clang-11.1.0/bin:/nix/store/czksxcbg7w21f3xb7v18vj58izwfhhwq-coreutils-8.32/bin:/nix/store/c43j0xkpiv1p1vvhvvjqrfj0anya1nz2-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/b8sijxn5c79ca97akmwjc0fw0fbzns4k-cctools-binutils-darwin-949.0.1/bin:/nix/store/1jipfiq5zpkw76lpngkbq8qcnva9cdwn-zulu11.48.21-ca-jdk-11.0.11/bin:/nix/store/czksxcbg7w21f3xb7v18vj58izwfhhwq-coreutils-8.32/bin:/nix/store/xgl93hkxf3dbk1zvsrh3lygsb3qrh78v-findutils-4.8.0/bin:/nix/store/imr49rln4ymkb9xy366h5ksydn3yygwf-diffutils-3.8/bin:/nix/store/i8vzwpizxfjcrvs2xl2vnalhgpzf2q43-gnused-4.8/bin:/nix/store/dbnx8gmcnqha34saw0m0gv81pq71fhds-gnugrep-3.6/bin:/nix/store/xdikb096j4mhhax298mhavadzcf36g8a-gawk-5.1.0/bin:/nix/store/qz7sn4ksivdbvn8k25cr9lb6pl3m34ly-gnutar-1.34/bin:/nix/store/hrshvc98dadw3qddnpyx12r9w620q72b-gzip-1.10/bin:/nix/store/yi3zdan6i5n20vx70a0n564y9ysqdxf9-bzip2-1.0.6.0.2-bin/bin:/nix/store/bbrs6jdw8q7i1i398v5l36pwqsj0z6sf-gnumake-4.3/bin:/nix/store/4ypbwcn0i98vix6b1z0d59d7qgvsxigz-bash-5.1-p8/bin:/nix/store/f6i53mcywvw6xc7wysya6lyi7vp4bkfk-patch-2.7.6/bin:/nix/store/rx2nay69ykn1dzb2dsi9cb7xw5n6d2hr-xz-5.2.5-bin/bin:/nix/store/4ypbwcn0i98vix6b1z0d59d7qgvsxigz-bash-5.1-p8/bin:/nix/store/czksxcbg7w21f3xb7v18vj58izwfhhwq-coreutils-8.32/bin:/nix/store/xgl93hkxf3dbk1zvsrh3lygsb3qrh78v-findutils-4.8.0/bin:/nix/store/xdikb096j4mhhax298mhavadzcf36g8a-gawk-5.1.0/bin:/nix/store/dbnx8gmcnqha34saw0m0gv81pq71fhds-gnugrep-3.6/bin:/nix/store/678x84qa6d2wrnvp8spkyk8qk1kd808j-gnutar-1.34/bin:/nix/store/i8vzwpizxfjcrvs2xl2vnalhgpzf2q43-gnused-4.8/bin:/nix/store/hrshvc98dadw3qddnpyx12r9w620q72b-gzip-1.10/bin:/nix/store/jjv1km1xbm7djp5zhilri51bh968n4l4-which-2.21/bin:/nix/store/mz4pp6mzzyjp1qdznzhkwm8qb4algk49-unzip-6.0/bin:/nix/store/wb7i7kfd6lx2xyxix44ajxqacsdiiab7-file-5.40/bin:/nix/store/g9wj864wxn9b0gpaq3jlaj6016f82vxn-zip-3.0/bin \
  /nix/store/rmjms2lalf44vcq9xl2qb6wcgras4wqc-bash/bin/bash -c 'source external/bazel_tools/tools/genrule/genrule-setup.sh; set -e -o pipefail && md5sum bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar bazel-out/darwin-opt/bin/src/main/java/net/starlark/java/eval/libcpu_profiler.dylib bazel-out/darwin-opt/bin/src/main/cpp/client bazel-out/darwin-opt/bin/src/main/tools/build-runfiles bazel-out/darwin-opt/bin/src/main/tools/process-wrapper bazel-out/darwin-opt/bin/src/main/tools/linux-sandbox bazel-out/darwin-opt/bin/tools/osx/xcode-locator bazel-out/darwin-opt/bin/src/embedded_tools_nojdk.zip | /sbin/md5 | head -c 32 > bazel-out/darwin-opt/bin/src/install_base_key_nojdk')
Execution platform: //:default_host_platform
/nix/store/rmjms2lalf44vcq9xl2qb6wcgras4wqc-bash/bin/bash: line 1: /sbin/md5: Operation not permitted
Target //src:bazel_nojdk failed to build
INFO: Elapsed time: 137.828s, Critical Path: 44.95s
INFO: 2747 processes: 189 internal, 1841 local, 717 worker.
FAILED: Build did NOT complete successfully

ERROR: Could not build Bazel
```
