From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 30 Nov 2020 14:32:50 +0000
Message-ID: <105439.c735821574@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-735821574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:

```
[1A[K
[1A[K
[1A[K
[1A[K
[1A[K[31m[1mERROR: [0m/private/tmp/nix-build-bazel-3.7.1.drv-0/bazel_1Ml8wqkK/out/external/com_google_protobuf/BUILD:470:10: Linking of rule '@com_google_protobuf//:protoc' failed (Exit 1): cc_wrapper.sh failed: error executing command 
  (cd /private/tmp/nix-build-bazel-3.7.1.drv-0/bazel_1Ml8wqkK/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/xyk4jplzpxb6p8cm3widrk7ziaa0fzhv-zip-3.0/bin:/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin:/nix/store/0mck84ig5kb8shfimbyh95q1l1l76q7b-unzip-6.0/bin:/nix/store/0kr56m7izdl3vjd1z3z93mbbbxj5dilv-which-2.21/bin:/nix/store/dbkd1i670cdm3dzh3wxhq33lf2sgd37q-bash/bin:/nix/store/9nl3fcrs1xzszq57iwlf60xz2ydzbj8n-cctools-port-949.0.1/bin:/nix/store/1nfvgyd3yhkiz4f38a0706w2k01q1mk7-clang-wrapper-6.0.1/bin:/nix/store/q83w0lxfs9wfzabpjxs538f64aam50q2-clang-6.0.1/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/585a9hfx0j3s60w6acgx8amcbnwwqczk-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/7wyjz9l8m3fl3c93ws224af3s0nvhh3m-zulu1.8.0_202-8.36.0.1/bin:/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/nggf2cl7ksb7ndzcl4nvb6c8hpklyaf8-findutils-4.7.0/bin:/nix/store/xqc84l3pdvzcf313ldjhcg3vrrv1xs9v-diffutils-3.7/bin:/nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin:/nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin:/nix/store/sid02y809av1wzc0wp9wkar308ry1sqd-gawk-5.1.0/bin:/nix/store/6qxcfbn03llkak3ylnyam2lpdxamydii-gnutar-1.32/bin:/nix/store/xzjx4kcl75c0dbv7018709gsl16gvywr-gzip-1.10/bin:/nix/store/ynxdp22ag51b67raxjklc0m3n71vdz28-bzip2-1.0.6.0.1-bin/bin:/nix/store/v09a9pk9kw8fp21af2hpyyxggbqhjczh-gnumake-4.3/bin:/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin:/nix/store/cw9k1mzhlqp306sxsg12k24b3gki834v-patch-2.7.6/bin:/nix/store/vr0zvhpaggl74vbry14idx21vjjc6dqi-xz-5.2.5-bin/bin:/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/nggf2cl7ksb7ndzcl4nvb6c8hpklyaf8-findutils-4.7.0/bin:/nix/store/sid02y809av1wzc0wp9wkar308ry1sqd-gawk-5.1.0/bin:/nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin:/nix/store/s7s7v2l731rz05idnbdprmjynlrd7n6b-gnutar-1.32/bin:/nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin:/nix/store/xzjx4kcl75c0dbv7018709gsl16gvywr-gzip-1.10/bin:/nix/store/0kr56m7izdl3vjd1z3z93mbbbxj5dilv-which-2.21/bin:/nix/store/0mck84ig5kb8shfimbyh95q1l1l76q7b-unzip-6.0/bin:/nix/store/09cyn6fj29fic4k5q6h2h9vm103dhrp7-file-5.39/bin:/nix/store/xyk4jplzpxb6p8cm3widrk7ziaa0fzhv-zip-3.0/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh -o bazel-out/host/bin/external/com_google_protobuf/protoc bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.o bazel-out/host/bin/external/com_google_protobuf/libprotoc_lib.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf_lite.a bazel-out/host/bin/third_party/zlib/libzlib_checked_in.a -lpthread -lm -lpthread -lm -lpthread -lm -lpthread -lm '-stdlib=libc++' -Wl,-L/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib -Wl,-L/nix/store/cbs1calcw6xh6dz7r1mxkijw4v4rgd1a-libc++-7.1.0/lib -Wl,-L/nix/store/3wnhbj0xfipva23yvnrgcfjlv924r12a-objc4-osx-10.12.6/lib -Wl,-L/nix/store/byirfzwb54iv0v56mj1crld2sg6z8qkv-libc++-6.0.1/lib -Wl,-L/nix/store/c00xjsrg94dynv1wx18jxhcsh15547b2-libc++abi-6.0.1/lib -Wl,-L/nix/store/yckj2fwd8rb0h35w7zbz800q7kzkh9l7-compiler-rt-6.0.1/lib -Wl,-L/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib -Wl,-L/nix/store/cbs1calcw6xh6dz7r1mxkijw4v4rgd1a-libc++-7.1.0/lib -Wl,-L/nix/store/3wnhbj0xfipva23yvnrgcfjlv924r12a-objc4-osx-10.12.6/lib -Wl,-L/nix/store/byirfzwb54iv0v56mj1crld2sg6z8qkv-libc++-6.0.1/lib -Wl,-L/nix/store/c00xjsrg94dynv1wx18jxhcsh15547b2-libc++abi-6.0.1/lib -Wl,-L/nix/store/yckj2fwd8rb0h35w7zbz800q7kzkh9l7-compiler-rt-6.0.1/lib -Wl,-F/nix/store/w9k2k0djxf6clhx5q4dz3f6k479cy2ww-apple-framework-CoreFoundation/Library/Frameworks -Wl,-F/nix/store/87ngq9bm636xg9kscijlmx4nndq559vn-apple-framework-CoreServices/Library/Frameworks -Wl,-F/nix/store/0q82bl61hakv566sanz8vb6kfg6w96ma-apple-framework-Foundation/Library/Frameworks -Wl,-S -undefined dynamic_lookup -headerpad_max_install_names -lstdc++ -lm)
Execution platform: //:default_host_platform
[32m[902 / 924][0m 3 actions, 2 running
    @com_github_grpc_grpc//:grpc_lb_policy_xds; 2s local
    @com_github_grpc_grpc//src/compiler:grpc_cpp_plugin; 0s local
    [Sched] Linking src/main/cpp/util/libnumbers.a

[1A[K
[1A[K
[1A[K
[1A[K0  0x1095f1a51  __assert_rtn + 129
1  0x1097ca444  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420
2  0x1097c7c6a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762
3  0x1097c8c5f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511
4  0x1097c92c0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128
5  0x1095f2ff4  main + 1860
A linker snapshot was created at:
	/tmp/protoc-2020-10-30-140946.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-6.0: error: linker command failed with exit code 1 (use -v to see invocation)
[32m[902 / 924][0m 3 actions, 2 running
    @com_github_grpc_grpc//:grpc_lb_policy_xds; 2s local
    @com_github_grpc_grpc//src/compiler:grpc_cpp_plugin; 0s local
    [Sched] Linking src/main/cpp/util/libnumbers.a

[1A[K
[1A[K
[1A[K
[1A[KTarget //src:bazel_nojdk failed to build
[32m[905 / 924][0m checking cached actions

[1A[K[31m[1mERROR: [0m/private/tmp/nix-build-bazel-3.7.1.drv-0/bazel_src/src/main/cpp/BUILD:112:10 Linking of rule '@com_google_protobuf//:protoc' failed (Exit 1): cc_wrapper.sh failed: error executing command 
  (cd /private/tmp/nix-build-bazel-3.7.1.drv-0/bazel_1Ml8wqkK/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/xyk4jplzpxb6p8cm3widrk7ziaa0fzhv-zip-3.0/bin:/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin:/nix/store/0mck84ig5kb8shfimbyh95q1l1l76q7b-unzip-6.0/bin:/nix/store/0kr56m7izdl3vjd1z3z93mbbbxj5dilv-which-2.21/bin:/nix/store/dbkd1i670cdm3dzh3wxhq33lf2sgd37q-bash/bin:/nix/store/9nl3fcrs1xzszq57iwlf60xz2ydzbj8n-cctools-port-949.0.1/bin:/nix/store/1nfvgyd3yhkiz4f38a0706w2k01q1mk7-clang-wrapper-6.0.1/bin:/nix/store/q83w0lxfs9wfzabpjxs538f64aam50q2-clang-6.0.1/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/585a9hfx0j3s60w6acgx8amcbnwwqczk-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/7wyjz9l8m3fl3c93ws224af3s0nvhh3m-zulu1.8.0_202-8.36.0.1/bin:/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/nggf2cl7ksb7ndzcl4nvb6c8hpklyaf8-findutils-4.7.0/bin:/nix/store/xqc84l3pdvzcf313ldjhcg3vrrv1xs9v-diffutils-3.7/bin:/nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin:/nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin:/nix/store/sid02y809av1wzc0wp9wkar308ry1sqd-gawk-5.1.0/bin:/nix/store/6qxcfbn03llkak3ylnyam2lpdxamydii-gnutar-1.32/bin:/nix/store/xzjx4kcl75c0dbv7018709gsl16gvywr-gzip-1.10/bin:/nix/store/ynxdp22ag51b67raxjklc0m3n71vdz28-bzip2-1.0.6.0.1-bin/bin:/nix/store/v09a9pk9kw8fp21af2hpyyxggbqhjczh-gnumake-4.3/bin:/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin:/nix/store/cw9k1mzhlqp306sxsg12k24b3gki834v-patch-2.7.6/bin:/nix/store/vr0zvhpaggl74vbry14idx21vjjc6dqi-xz-5.2.5-bin/bin:/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin:/nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin:/nix/store/nggf2cl7ksb7ndzcl4nvb6c8hpklyaf8-findutils-4.7.0/bin:/nix/store/sid02y809av1wzc0wp9wkar308ry1sqd-gawk-5.1.0/bin:/nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin:/nix/store/s7s7v2l731rz05idnbdprmjynlrd7n6b-gnutar-1.32/bin:/nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin:/nix/store/xzjx4kcl75c0dbv7018709gsl16gvywr-gzip-1.10/bin:/nix/store/0kr56m7izdl3vjd1z3z93mbbbxj5dilv-which-2.21/bin:/nix/store/0mck84ig5kb8shfimbyh95q1l1l76q7b-unzip-6.0/bin:/nix/store/09cyn6fj29fic4k5q6h2h9vm103dhrp7-file-5.39/bin:/nix/store/xyk4jplzpxb6p8cm3widrk7ziaa0fzhv-zip-3.0/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh -o bazel-out/host/bin/external/com_google_protobuf/protoc bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.o bazel-out/host/bin/external/com_google_protobuf/libprotoc_lib.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf.a bazel-out/host/bin/external/com_google_protobuf/libprotobuf_lite.a bazel-out/host/bin/third_party/zlib/libzlib_checked_in.a -lpthread -lm -lpthread -lm -lpthread -lm -lpthread -lm '-stdlib=libc++' -Wl,-L/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib -Wl,-L/nix/store/cbs1calcw6xh6dz7r1mxkijw4v4rgd1a-libc++-7.1.0/lib -Wl,-L/nix/store/3wnhbj0xfipva23yvnrgcfjlv924r12a-objc4-osx-10.12.6/lib -Wl,-L/nix/store/byirfzwb54iv0v56mj1crld2sg6z8qkv-libc++-6.0.1/lib -Wl,-L/nix/store/c00xjsrg94dynv1wx18jxhcsh15547b2-libc++abi-6.0.1/lib -Wl,-L/nix/store/yckj2fwd8rb0h35w7zbz800q7kzkh9l7-compiler-rt-6.0.1/lib -Wl,-L/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib -Wl,-L/nix/store/cbs1calcw6xh6dz7r1mxkijw4v4rgd1a-libc++-7.1.0/lib -Wl,-L/nix/store/3wnhbj0xfipva23yvnrgcfjlv924r12a-objc4-osx-10.12.6/lib -Wl,-L/nix/store/byirfzwb54iv0v56mj1crld2sg6z8qkv-libc++-6.0.1/lib -Wl,-L/nix/store/c00xjsrg94dynv1wx18jxhcsh15547b2-libc++abi-6.0.1/lib -Wl,-L/nix/store/yckj2fwd8rb0h35w7zbz800q7kzkh9l7-compiler-rt-6.0.1/lib -Wl,-F/nix/store/w9k2k0djxf6clhx5q4dz3f6k479cy2ww-apple-framework-CoreFoundation/Library/Frameworks -Wl,-F/nix/store/87ngq9bm636xg9kscijlmx4nndq559vn-apple-framework-CoreServices/Library/Frameworks -Wl,-F/nix/store/0q82bl61hakv566sanz8vb6kfg6w96ma-apple-framework-Foundation/Library/Frameworks -Wl,-S -undefined dynamic_lookup -headerpad_max_install_names -lstdc++ -lm)
Execution platform: //:default_host_platform
[32m[905 / 924][0m checking cached actions

[1A[K[32mINFO: [0mElapsed time: 418.811s, Critical Path: 45.58s
[32m[905 / 924][0m checking cached actions

[1A[K[32mINFO: [0m905 processes: 107 internal, 798 local.
[32m[905 / 924][0m checking cached actions

[1A[K[31m[1mFAILED:[0m Build did NOT complete successfully

[1A[K[31m[1mFAILED:[0m Build did NOT complete successfully
[0m
ERROR: Could not build Bazel
```
