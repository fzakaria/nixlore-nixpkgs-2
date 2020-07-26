From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building jdk14 fails
Date: Sun, 26 Jul 2020 14:49:53 +0000
Message-ID: <93922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93922
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
 building the package `jdk14` fails.

**To Reproduce**
Steps to reproduce the behavior:
1. `NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz nix-shell --pure -p jdk14`
2. execute and wait

**Expected behavior**
 Successfully building jdk14.

**Notify maintainers**
@edwtjo 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre235279.5717d9d2f7c"`
 - channels(sivizius): `""`
 - nixpkgs: `/nix/store/sg3gjhyhpln88cavabdpgaf5lzgmdb9p-master.tar.gz`
```

**Error**
```
…
Tools summary:
* Boot JDK:       openjdk version "13.0.2" 2020-01-14 OpenJDK Runtime Environment AdoptOpenJDK (build 13.0.2+8) OpenJDK 64-Bit Server VM AdoptOpenJDK (build 13.0.2+8, mixed mode, sharing)  (at /nix/store/jpmmdsyr8ws0kcr9mxqlpdqbk5mjn1zh-adoptopenjdk-hotspot-bin-13.0.2)
* Toolchain:      gcc (GNU Compiler Collection)
* C Compiler:     Version 9.3.0 (at /nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/gcc)
* C++ Compiler:   Version 9.3.0 (at /nix/store/q4xzgxvcbdy30cyd609y2cs5a50fwdrk-gcc-wrapper-9.3.0/bin/g++)

Build performance summary:
* Cores to use:   8
* Memory limit:   15837 MB

The following warnings were produced. Repeated here for convenience:
WARNING: Ignoring value of READELF from the environment. Use command line variables instead.
WARNING: Ignoring value of AR from the environment. Use command line variables instead.
WARNING: Ignoring value of STRIP from the environment. Use command line variables instead.
WARNING: Ignoring value of NM from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJCOPY from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJDUMP from the environment. Use command line variables instead.

building
build flags: SHELL=/nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash all
Note: Command line contains non-control variables:
* SHELL=/nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Note: Command line contains non-control variables:
* SHELL=/nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Building target 'all' in configuration 'linux-x86_64-server-release'
make[3]: *** No rule to make target '/build/jdk14u-jdk-14.0.1-ga/build/linux-x86_64-server-release/buildtools/langtools_tools_classes/_the.BUILD_TOOLS_LANGTOOLS.vardeps', needed by '/build/jdk14u-jdk-14.0.1-ga/build/linux-x86_64-server-release/buildtools/langtools_tools_classes/_the.BUILD_TOOLS_LANGTOOLS_batch'.  Stop.
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [make/Main.gmk:70: buildtools-langtools] Error 2
make[2]: *** Waiting for unfinished jobs....
make[3]: *** No rule to make target '/build/jdk14u-jdk-14.0.1-ga/build/linux-x86_64-server-release/make-support/vardeps/make/ModuleWrapper.gmk/java.base/ORDERED_CFG_VARIANTS.vardeps', needed by '/build/jdk14u-jdk-14.0.1-ga/build/linux-x86_64-server-release/support/modules_libs/java.base/jvm.cfg'.  Stop.
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [make/Main.gmk:158: java.base-copy] Error 2

ERROR: Build failed for target 'all' in configuration 'linux-x86_64-server-release' (exit code 2)

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/jdk14u-jdk-14.0.1-ga/make/Init.gmk:312: main] Error 2
make: *** [/build/jdk14u-jdk-14.0.1-ga/make/Init.gmk:186: all] Error 2
builder for '/nix/store/qipiakc4i8snjh7696r5bn9z25nf8b43-openjdk-14.0.1-ga.drv' failed with exit code 2
error: build of '/nix/store/qipiakc4i8snjh7696r5bn9z25nf8b43-openjdk-14.0.1-ga.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93922
