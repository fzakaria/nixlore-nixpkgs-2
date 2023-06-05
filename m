From: "daniel-sampliner" <daniel-sampliner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swt:_4.5=E2=86=92_4.33?=
Date: Mon, 05 Jun 2023 01:00:48 +0000
Message-ID: <219771.c1575890850@nixpkgs.nixlore.dev>
In-Reply-To: <219771@nixpkgs.nixlore.dev>
References: <219771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219771#issuecomment-1575890850
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue while trying to build  https://github.com/BiglySoftware/BiglyBT, so I took a crack at updating to the latest SWT version [here](https://github.com/NixOS/nixpkgs/compare/master...daniel-sampliner:swt-4-27).

This seems to work for my purposes (in that BiglyBT builds and the entire UI appears functional), however there is a a conflict with trying to merge that back in. A couple of packages are relying on a jdk8 build of SWT, however SWT has not supported jdk8 [for a couple years](https://github.com/eclipse-platform/eclipse.platform.swt/commit/a5bcf2d76d3440a0bb5745054f89b191d3228c98); attempting to use jdk8 causes the build to fail:
```
     [exec] Building GTK3 bindings:
     [exec] gcc  -DSWT_VERSION=4958r2    -DLINUX -DGTK -I/nix/store/4agh2lx6ggpp5g3zl9a2w5a0h0a78nwy-openjdk-8u352-ga/lib/openjdk/include -I/nix/store/4agh2lx6ggpp5g3zl9>
     [exec] *** GTK3 Build failed, aborting further actions..
     [exec] swt.c: In function 'JNI_OnLoad':
     [exec] swt.c:24:16: error: 'JNI_VERSION_10' undeclared (first use in this function); did you mean 'JNI_VERSION_1_6'?
     [exec]    24 |         return JNI_VERSION_10;
     [exec]       |                ^~~~~~~~~~~~~~
     [exec]       |                JNI_VERSION_1_6
     [exec] swt.c:24:16: note: each undeclared identifier is reported only once for each function it appears in
     [exec] make: *** [make_linux.mak:142: swt.o] Error 1
```

The packages relying on swt_jdk8 appear to be:

* [tuxguitar](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L34885)
* [areca](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L38882)

I'll try to take a look at them to see if they can use newer jdk/SWT without much hassle.
