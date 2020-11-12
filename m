From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hexbin RPackage error
Date: Thu, 12 Nov 2020 17:09:50 +0000
Message-ID: <103624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103624
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

r hexbin package install error.
```shell
> nix-shell -p pkgs.rPackages.hexbin

...
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
/Users/Nasy/.nix/store/cbhp0qn257m1dp49lzsawfijnacpyjwj-clang-wrapper-7.1.0/bin/cc -I"/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/include" -DNDEBUG   -isystem /Users/Nasy/.nix/store/js4agldaxa5j098qkjqzk497dhjgiskp-libc++-7.1.0/include/c++/v1   -fPIC  -g -O2  -c reg.c -o reg.o
/Users/Nasy/.nix/store/cbhp0qn257m1dp49lzsawfijnacpyjwj-clang-wrapper-7.1.0/bin/cc -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -single_module -multiply_defined suppress -L/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/lib -L/Users/Nasy/.nix/store/js4agldaxa5j098qkjqzk497dhjgiskp-libc++-7.1.0/lib -o hexbin.so hbin.o hcell.o herode.o hsm.o reg.o -L/Users/Nasy/.nix/store/cjm8hy33c6vc09sw9q6inyq91a19xmkn-gfortran-9.3.0-lib/lib -L/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin -L/Users/Nasy/.nix/store/d1qz9ipd78dp674pzwjhmc2hqjn9nzr2-gfortran-9.3.0/lib/gcc/x86_64-apple-darwin/9.3.0 -L/Users/Nasy/.nix/store/d1qz9ipd78dp674pzwjhmc2hqjn9nzr2-gfortran-9.3.0/lib -lintl -liconv -lgfortran -lquadmath -lm -L/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
ld: library not found for -liconv
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/share/make/shlib.mk:10: hexbin.so] Error 1
ERROR: compilation failed for package 'hexbin'
* removing '/Users/Nasy/.nix/store/h86j5x7nsl930hh9dj6g230mw8a5gnrr-r-hexbin-1.28.1/library/hexbin'
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------- nix-shell
builder for '/Users/Nasy/.nix/store/wp7hr580p2cnq1irn0j6nwqgpnx3718s-r-hexbin-1.28.1.drv' failed with exit code 1
```
```shell
> nix-shell -p pkgs.rPackages.hexbin

this derivation will be built:
  /Users/Nasy/.nix/store/wp7hr580p2cnq1irn0j6nwqgpnx3718s-r-hexbin-1.28.1.drv
building '/Users/Nasy/.nix/store/wp7hr580p2cnq1irn0j6nwqgpnx3718s-r-hexbin-1.28.1.drv'...
unpacking sources
unpacking source archive /Users/Nasy/.nix/store/nrglipd0haccyp1gkjnsbcs0pnpjnnbh-hexbin_1.28.1.tar.gz
source root is hexbin
setting SOURCE_DATE_EPOCH to timestamp 1580746802 of file hexbin/MD5
patching sources
configuring
building
running tests
installing
* installing *source* package 'hexbin' ...
** package 'hexbin' successfully unpacked and MD5 sums checked
** using staged installation
** libs
/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin/gfortran -fno-optimize-sibling-calls  -fPIC  -g -O2  -c hbin.f -o hbin.o
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin/gfortran -fno-optimize-sibling-calls  -fPIC  -g -O2  -c hcell.f -o hcell.o
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin/gfortran -fno-optimize-sibling-calls  -fPIC  -g -O2  -c herode.f -o herode.o
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin/gfortran -fno-optimize-sibling-calls  -fPIC  -g -O2  -c hsm.f -o hsm.o
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ikf18b57cap7gf3wpsp78s00l47nmyli-apple-framework-Cocoa/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/7q9ahz98z1pvcq5h4kcja8yx1il3w9kh-apple-framework-AppKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hxlk4cjiqhl8n1vf2b5dz4qxpba2gqap-apple-framework-AudioToolbox/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ww1d6rqakk8d4np84dklmm68g841ylkg-apple-framework-CoreAudio/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ymi6d35y7r9av7hg3rcgqm9sy7jq5c2x-apple-framework-IOKit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/hharsj3najvc84mg0rxfx78d9cix56lp-apple-framework-CoreMIDI/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3l9w232cqcg6vnpi59bqa298ddmpxkfc-apple-framework-AudioUnit/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ii165mshd2v4fjda1z17vci06yk487bv-apple-framework-Carbon/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5ck2hr53rnhj7kfd5p08cd8qn72zdrcf-apple-framework-ApplicationServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b2rk56nrklwkb7dnqwqfzxilnvadp3ca-apple-framework-CoreServices/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/pfd53i90ychnvhrrrilczb46s9fmk75c-apple-framework-CFNetwork/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1n3ls2561qw0r7b7kd2naw5696cw4085-apple-framework-CoreFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/iprjzdkan3pagw5hs47pjf6mx3b05gnb-apple-framework-CoreData/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ss99k6mkznngn7bb3zbl46aijrkzryn6-apple-framework-DiskArbitration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b1ivqimjbln8af4y20swphkd4rhn53aa-apple-framework-Security/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5fjhsvi4q1l2dakr30w1qb1vzkq16qy4-apple-framework-NetFS/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/5zf1g9i099xdhcm3njn2sm7x1y5kwfj9-apple-framework-OpenDirectory/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/n0m63h37xwa0cnsmw46yh89nmhs153mj-apple-framework-ServiceManagement/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/fqmjzcmnps32bf90ljmrrf6bjvhqi375-apple-framework-CoreText/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b7pfk35l85phx60mhdn7vy614d503grk-apple-framework-CoreGraphics/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/3j9nhv8bv9kp7hwllb1g1iwad6fcnjsj-apple-framework-Accelerate/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/p0p45fw4ik0y5r2169gbw1an7rjwf98i-apple-framework-CoreWLAN/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1q32f1qib22dnas6x5zkqdwa1wh0n410-apple-framework-SecurityFoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/ayxm3ykq4l7rycvh7na4f6l0hxnr3bbx-apple-framework-IOBluetooth/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/jsr166niqvkmd4sqniapxv54b5incamm-apple-framework-IOSurface/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/12pfgp4asgq86ic53fn76a3w5k0zq5li-apple-framework-SystemConfiguration/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qazahkjqd251lvnr11ww16pii0mfk0ad-apple-framework-ImageIO/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/37q998glzga85h43b59j0ldjxsia2p3y-apple-framework-Foundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/lmnwnyjv470rabmgdili2mycqfmzakam-apple-framework-QuartzCore/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qzi2arqvjq5za4zzpl39zc3pqpkc5kd9-apple-framework-CoreVideo/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/qj1sq4da7p3klnl9whppf3jcccf09b5c-apple-framework-OpenGL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/b40qv3sdhm1rk94h44607kcm9yaq9wvm-apple-framework-OpenCL/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/rz4d9c59b4qlj0vkj0z8b11kdkcybmza-apple-framework-CoreImage/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/vagi7ffi1gm78v8azlydzmb1phkq28y9-apple-framework-Metal/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-iframework /Users/Nasy/.nix/store/1qzfhkqivspgy8m3wrfiw1g4kf7vm6g1-swift-corefoundation/Library/Frameworks' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
/Users/Nasy/.nix/store/cbhp0qn257m1dp49lzsawfijnacpyjwj-clang-wrapper-7.1.0/bin/cc -I"/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/include" -DNDEBUG   -isystem /Users/Nasy/.nix/store/js4agldaxa5j098qkjqzk497dhjgiskp-libc++-7.1.0/include/c++/v1   -fPIC  -g -O2  -c reg.c -o reg.o
/Users/Nasy/.nix/store/cbhp0qn257m1dp49lzsawfijnacpyjwj-clang-wrapper-7.1.0/bin/cc -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -single_module -multiply_defined suppress -L/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/lib -L/Users/Nasy/.nix/store/js4agldaxa5j098qkjqzk497dhjgiskp-libc++-7.1.0/lib -o hexbin.so hbin.o hcell.o herode.o hsm.o reg.o -L/Users/Nasy/.nix/store/cjm8hy33c6vc09sw9q6inyq91a19xmkn-gfortran-9.3.0-lib/lib -L/Users/Nasy/.nix/store/97jz346rbixw9a74bsh6ghdxx30999m9-gfortran-wrapper-9.3.0/bin -L/Users/Nasy/.nix/store/d1qz9ipd78dp674pzwjhmc2hqjn9nzr2-gfortran-9.3.0/lib/gcc/x86_64-apple-darwin/9.3.0 -L/Users/Nasy/.nix/store/d1qz9ipd78dp674pzwjhmc2hqjn9nzr2-gfortran-9.3.0/lib -lintl -liconv -lgfortran -lquadmath -lm -L/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
ld: library not found for -liconv
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/Users/Nasy/.nix/store/skz7f98hxgw07fkn75ljlcdl8llz0jsj-R-4.0.3/lib/R/share/make/shlib.mk:10: hexbin.so] Error 1
ERROR: compilation failed for package 'hexbin'
* removing '/Users/Nasy/.nix/store/h86j5x7nsl930hh9dj6g230mw8a5gnrr-r-hexbin-1.28.1/library/hexbin'
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------- nix-shell
builder for '/Users/Nasy/.nix/store/wp7hr580p2cnq1irn0j6nwqgpnx3718s-r-hexbin-1.28.1.drv' failed with exit code 1
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103624
