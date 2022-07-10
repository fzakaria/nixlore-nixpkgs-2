From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 22.05 (rev 71d7a4c037) VirtualBox 6.1.34 fails to bulid on hardened kernel
Date: Sun, 10 Jul 2022 07:58:09 +0000
Message-ID: <180877.c1179677518@nixpkgs.nixlore.dev>
In-Reply-To: <180877@nixpkgs.nixlore.dev>
References: <180877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180877#issuecomment-1179677518
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some observations:

* The VirtualBox derivation builds fine on my machines (which is using a not-hardened kernel), also on hydra:

  https://hydra.nixos.org/build/183239913#tabs-summary

* The build fails if running the hardened kernel while building; tested by me with `5.15.51-hardened1`.

  If this kernel is running, the older VirtualBox 6.1.30 fails to build as well.

  Actually, the problem also occurs if older versions of the hardened kernel and of the VirtualBox sources are used: I booted the hardened kernel (`5.15.41-hardened1`) of the only beta release of NixOS 22.05

  https://releases.nixos.org/nixos/22.05/nixos-22.05beta67.6efc186e607

  and tried to build VirtualBox (6.1.30, also from that beta release) locally: It failed with the same error.

  So it looks like the recent updates of VirtualBox (https://github.com/NixOS/nixpkgs/pull/177413 , https://github.com/NixOS/nixpkgs/pull/180564) are not related to the issue reported here.

* The segmentation fault seen in the log file happens while calling

  `$(QUIET)$(REDIRECT) -wo $@ -- $(SED) -f $< $(filter %.h,$^)`

  which translates to

  `kmk_builtin_redirect -wo /build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h -- /build/VirtualBox-6.1.34/kBuild/bin/linux.amd64/kmk_sed -f /build/VirtualBox-6.1.34/src/VBox/Runtime/common/err/errmsg.sed /build/VirtualBox-6.1.34/include/iprt/err.h /build/VirtualBox-6.1.34/include/VBox/err.h` .

  Apparently, something in VirtualBox'es build system doesn't play well with the hardened kernel.

* Modifying the `buildPhase` so that it invokes the offending `kmk_sed` command

  `/build/VirtualBox-6.1.34/kBuild/bin/linux.amd64/kmk_sed -f /build/VirtualBox-6.1.34/src/VBox/Runtime/common/err/errmsg.sed /build/VirtualBox-6.1.34/include/iprt/err.h /build/VirtualBox-6.1.34/include/VBox/err.h`

  directly (without `kmk` and `kmk_builtin_redirect` around it) does not trigger the segmentation fault.

  So the cause of the issue might be a combination of the hardened kernel and of `kmk_builtins_redirect` and `kmk_sed` from VirtualBox'es build system.

@stefano-m , did compiling virtualbox with a hardened kernel ever work in NixOS 22.05?  I failed to accomplish this even with the very first release.

Since compiling works fine with the "normal" (not hardened) kernel, I guess the problem is caused by one of the modifications that set the hardened kernel apart from the "normal" kernels.  To find the exact cause, one would probably have to disable these modifications one by one and see which one makes the problem go away.
