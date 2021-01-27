From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Wed, 27 Jan 2021 21:09:47 +0000
Message-ID: <106984.c768579076@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768579076
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> checks are green now 🥳

Awesome!

I've quickly tried locally on Catalina (10.15.7) and it fails as follows:
```
[530 / 2,263] 16 actions running
    @com_google_protobuf//:protoc_lib; 6s local
    @com_google_protobuf//:protoc_lib; 6s local
    Compiling third_party/ijar/classfile.cc; 2s local
    Compiling src/google/protobuf/reflection_ops.cc; 1s local
    Compiling src/google/protobuf/compiler/importer.cc; 1s local
    Compiling src/google/protobuf/util/internal/json_escaping.cc; 1s local
    @com_google_protobuf//:protobuf; 1s local
    Linking external/bazel_tools/.../ijar/zipper [for host]; 1s local ...
ERROR: /private/tmp/nix-build-bazel-4.0.0.drv-0/bazel_tbc0uiNy/out/external/bazel_tools/third_party/ijar/BUILD:72:10: Linking external/bazel_tools/third_party/ijar/zipper [for host] failed: (Exit 1): cc_wrapper.sh failed: error executing command
  (cd /private/tmp/nix-build-bazel-4.0.0.drv-0/bazel_tbc0uiNy/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/ghdbgzd3rx7q497r7icff3hk83gn7v7c-zip-3.0/bin:/nix/store/nyrgyvvx7nz6ws6xy39wg8yysvgl0wxq-python3-3.8.7/bin:/nix/store/klwibpcnpx41nd07mglfqhqnv24qbyp4-unzip-6.0/bin:/nix/store/495qnygsihllpk2sf38mfk96n0bq954w-which-2.21/bin:/nix/store/5m5rqrpqfb7jhjy83fgql2qp3vhj4jpy-bash/bin:/nix/store/92c1pmlg9m6jdzpvrk5qy33sf1ya8zch-cctools-port-949.0.1/bin:/nix/store/njgrfgp7ws3mw2ipw9d56rac3irlk36f-clang-wrapper-6.0.1/bin:/nix/store/1fzlgsnkd232qq43lb5rl54rmwlggbmi-clang-6.0.1/bin:/nix/store/la203av8kn0ys79yykjbwkiip7li95c1-coreutils-8.32/bin:/nix/store/zfx9b0dkr3b04dx0lb7k2ryig0h04plh-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/rih2pjsr7p9dwwa6j3kdvpw4gdka7ik6-cctools-binutils-darwin-949.0.1/bin:/nix/store/la203av8kn0ys79yykjbwkiip7li95c1-coreutils-8.32/bin:/nix/store/xl4iq6714cjwcp52s9rsad09428qwv6g-zulu1.8.0_202-8.36.0.1/bin:/nix/store/nyrgyvvx7nz6ws6xy39wg8yysvgl0wxq-python3-3.8.7/bin:/nix/store/la203av8kn0ys79yykjbwkiip7li95c1-coreutils-8.32/bin:/nix/store/q1kcsx96nqr11lbzm5j7vnqhkim03syp-findutils-4.7.0/bin:/nix/store/3fvanh6lp4cimxy3l10mjhiijiqzisic-diffutils-3.7/bin:/nix/store/z7l0bq1fcz60v6h57xb4ad8wllma29hm-gnused-4.8/bin:/nix/store/47i2968jigckis49wgk1k1271dasjrz1-gnugrep-3.6/bin:/nix/store/sbjrzw1h529szdnypkalivarllcbj7zh-gawk-5.1.0/bin:/nix/store/3xfgx6c6y39pzrr6v4fbsifr5ga25z9b-gnutar-1.32/bin:/nix/store/v14kf9ixn5zbygh3vwij6cdr8x070h4z-gzip-1.10/bin:/nix/store/javc44l83416mp8m0d7w0zkxnxvnscky-bzip2-1.0.6.0.1-bin/bin:/nix/store/887s15ivmsxkbs9b2yklc0a41k4wwsnw-gnumake-4.3/bin:/nix/store/fb2pkc446jgwxn98hgabhsjkj7scb57y-bash-4.4-p23/bin:/nix/store/9mlh23a4ax1xnhhm1bp6agqn8ks1n48d-patch-2.7.6/bin:/nix/store/n79yia82bnf16y93nb3mr67ygdv6hdhh-xz-5.2.5-bin/bin:/nix/store/fb2pkc446jgwxn98hgabhsjkj7scb57y-bash-4.4-p23/bin:/nix/store/la203av8kn0ys79yykjbwkiip7li95c1-coreutils-8.32/bin:/nix/store/q1kcsx96nqr11lbzm5j7vnqhkim03syp-findutils-4.7.0/bin:/nix/store/sbjrzw1h529szdnypkalivarllcbj7zh-gawk-5.1.0/bin:/nix/store/47i2968jigckis49wgk1k1271dasjrz1-gnugrep-3.6/bin:/nix/store/jp629ddmy3yv4yrmrwi51bbg1zhaj5r3-gnutar-1.32/bin:/nix/store/z7l0bq1fcz60v6h57xb4ad8wllma29hm-gnused-4.8/bin:/nix/store/v14kf9ixn5zbygh3vwij6cdr8x070h4z-gzip-1.10/bin:/nix/store/495qnygsihllpk2sf38mfk96n0bq954w-which-2.21/bin:/nix/store/klwibpcnpx41nd07mglfqhqnv24qbyp4-unzip-6.0/bin:/nix/store/hk7cpj4ahiwn7b0chdh0a3gvs8y8xqd8-file-5.39/bin:/nix/store/ghdbgzd3rx7q497r7icff3hk83gn7v7c-zip-3.0/bin:/nix/store/pi9vvlavr5k7z65fpalb77vl71pxg212-python-2.7.18/bin:/nix/store/nyrgyvvx7nz6ws6xy39wg8yysvgl0wxq-python3-3.8.7/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh @bazel-out/host/bin/external/bazel_tools/third_party/ijar/zipper-2.params)
Execution platform: //:default_host_platform
[532 / 2,263] 15 actions running
    @com_google_protobuf//:protoc_lib; 6s local
    @com_google_protobuf//:protoc_lib; 6s local
    Compiling third_party/ijar/classfile.cc; 2s local
    Compiling src/google/protobuf/reflection_ops.cc; 1s local
    Compiling src/google/protobuf/compiler/importer.cc; 1s local
    Compiling src/google/protobuf/util/internal/json_escaping.cc; 1s local
    @com_google_protobuf//:protobuf; 1s local
    Compiling src/google/protobuf/dynamic_message.cc; 1s local ...
0  0x104223871  __assert_rtn + 129
1  0x1043fc424  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420
2  0x1043f9c4a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762
3  0x1043fac3f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511
4  0x1043fb2a0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128
5  0x104224e14  main + 1860
A linker snapshot was created at:
        /tmp/zipper-2021-00-28-080003.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-6.0: error: linker command failed with exit code 1 (use -v to see invocation)
[532 / 2,263] 15 actions running
    @com_google_protobuf//:protoc_lib; 6s local
    @com_google_protobuf//:protoc_lib; 6s local
    Compiling third_party/ijar/classfile.cc; 2s local
    Compiling src/google/protobuf/reflection_ops.cc; 1s local
    Compiling src/google/protobuf/compiler/importer.cc; 1s local
    Compiling src/google/protobuf/util/internal/json_escaping.cc; 1s local
    @com_google_protobuf//:protobuf; 1s local
    Compiling src/google/protobuf/dynamic_message.cc; 1s local ...
Target //src:bazel_nojdk failed to build
[547 / 2,263] checking cached actions
INFO: Elapsed time: 81.207s, Critical Path: 51.60s
[547 / 2,263] checking cached actions
INFO: 547 processes: 181 internal, 329 local, 37 worker.
[547 / 2,263] checking cached actions
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully

ERROR: Could not build Bazel
builder for '/nix/store/a5c3a6bw3n0qkcqx3h01s20x7a347r81-bazel-4.0.0.drv' failed with exit code 1
error: build of '/nix/store/a5c3a6bw3n0qkcqx3h01s20x7a347r81-bazel-4.0.0.drv' failed
```
