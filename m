From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Tue, 11 Jan 2022 16:21:02 +0000
Message-ID: <145168.c1010128804@nixpkgs.nixlore.dev>
In-Reply-To: <145168@nixpkgs.nixlore.dev>
References: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-1010128804
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now seems to be preventing `zsh` from building on this platform! 😱
```
error: builder for '/nix/store/mhhnac2k3xjnb6jsndzj63gnd91wb1x4-diskdev_cmds-593.drv' failed with exit code 1;
       last 10 log lines:
       > /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:178:29: error: use of undeclared identifier 'MAXPARTITIONS'
       >     for (index = 0; index < MAXPARTITIONS; index++)
       >                             ^
       > 4 errors generated.
       >
       > ** BUILD FAILED **
       >
       > The following build commands failed:
       >     CompileC /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/Intermediates/diskdev_cmds.build/Release/libdisk.build/Objects-normal/arm64/dkdisklabel.o disklib/dkdisklabel.c normal arm64 c com.apple.compilers.llvm.clang.1_0.compiler
       > (1 failure)
       For full logs, run 'nix log /nix/store/mhhnac2k3xjnb6jsndzj63gnd91wb1x4-diskdev_cmds-593.drv'.
error: 1 dependencies of derivation '/nix/store/s1s0pxldwb8cmskc3wck2m8ag4sqx3rs-fdisk-diskdev_cmds-593.drv' failed to build
building '/nix/store/2yipyqxhdx1qqfy1jppjbh1r2hghsbvl-patches.drv'...
error: 1 dependencies of derivation '/nix/store/03g8mlz5vv9jrspnalyngzx36k2bw6cm-util-linux-1003.1-2008.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ixixzd42gf75nypdjxyad35gvzxcwphd-zsh-5.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mx70a1whvh3vi6337q62rd57ykab8lpb-zsh-5.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i5rnnhxp1yr7pl867h6bhpk5rrlasqlm-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sr66byxazyb3cm8dbdq54wx8064vdccy-gitstatus-1.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/61smnpxjcwrsvyyy1qyvjlf4lkmfi6nm-zsh-syntax-highlighting-0.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/126vkphg3mai2y5wf8wj0vdh2mk5dqa5-darwin-system-22.05pre345162.81f05d871fa+darwin4.0000000.drv' failed to build
```
