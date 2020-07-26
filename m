From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel is currently broken on Darwin
Date: Sun, 26 Jul 2020 21:31:28 +0000
Message-ID: <93787.c664043114@nixpkgs.nixlore.dev>
In-Reply-To: <93787@nixpkgs.nixlore.dev>
References: <93787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93787#issuecomment-664043114
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose this might be related: [f3f7612](https://github.com/NixOS/nixpkgs/commit/f3f7612a409e4ebbec634ab7f20e094f206d396a)

It's possible. I reverted 704daf7a6e4e5f26c5b0ad67ed8bd1b2090aa8ed, 1085403acdbaa7337d6074074f69ec6698226474, and f3f7612a409e4ebbec634ab7f20e094f206d396a but I could not verify that it works because gcc failed to build.

gcc error
```
make[3]: Entering directory '/private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/build/x86_64-apple-darwin/libstdc++-v3/include'
echo timestamp > stamp-pb                                                           
echo timestamp > stamp-host                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
make[3]: [Makefile:1773: x86_64-apple-darwin/bits/largefile-config.h] Error 1 (ignored)
make[3]: [Makefile:1774: x86_64-apple-darwin/bits/largefile-config.h] Error 1 (ignored)
echo 0 > stamp-namespace-version               
echo 1 > stamp-visibility                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
echo 1 > stamp-extern-template                        
echo 1 > stamp-dual-abi                               
echo 1 > stamp-cxx11-abi              
echo 1 > stamp-allocator-new                                                                                              
echo 'define _GLIBCXX_USE_FLOAT128 1' > stamp-float128
sed -e '/^#pragma/b' \                                                                                                    
    -e '/^#/s/\([ABCDEFGHIJKLMNOPQRSTUVWXYZ_][ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*\)/_GLIBCXX_\1/g' \
    -e 's/_GLIBCXX_SUPPORTS_WEAK/__GXX_WEAK__/g' \    
    -e 's/_GLIBCXX___MINGW32_GLIBCXX___/__MINGW32__/g' \
    -e 's,^#include "\(.*\)",#include <bits/\1>,g' \                                                                      
    < /private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/gcc-9.3.0/libstdc++-v3/../libgcc/gthr.h > x86_64-apple-darwin/bits/gthr.h
sed -e 's/\(UNUSED\)/_GLIBCXX_\1/g' \                                                                                     
    -e 's/\(GCC[ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*_H\)/_GLIBCXX_\1/g' \
    < /private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/gcc-9.3.0/libstdc++-v3/../libgcc/gthr-single.h > x86_64-apple-darwin/bits/gthr-single.h
sed -e 's/\(UNUSED\)/_GLIBCXX_\1/g' \   
    -e 's/\(GCC[ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*_H\)/_GLIBCXX_\1/g' \                                                        
    -e 's/SUPPORTS_WEAK/__GXX_WEAK__/g' \          
    -e 's/\([ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*USE_WEAK\)/_GLIBCXX_\1/g' \                                                     
    < /private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/gcc-9.3.0/libstdc++-v3/../libgcc/gthr-posix.h > x86_64-apple-darwin/bits/gthr-posix.h
sed -e 's/\(UNUSED\)/_GLIBCXX_\1/g' \            
    -e 's/\(GCC[ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*_H\)/_GLIBCXX_\1/g' \
    -e 's/SUPPORTS_WEAK/__GXX_WEAK__/g' \                   
    -e 's/\([ABCDEFGHIJKLMNOPQRSTUVWXYZ_]*USE_WEAK\)/_GLIBCXX_\1/g' \                                                     
    -e 's,^#include "\(.*\)",#include <bits/\1>,g' \                 
    < /private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/gcc-9.3.0/libstdc++-v3/../libgcc/gthr-posix.h > x86_64-apple-darwin/bits/gthr-default.h
make[3]: Leaving directory '/private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/build/x86_64-apple-darwin/libstdc++-v3/include'
make[2]: Leaving directory '/private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/build'
make[1]: *** [Makefile:20904: stage1-bubble] Error 2
make[1]: Leaving directory '/private/var/folders/60/dfpn4wfs3v7d68xvg1_r8h0w0000gq/T/nix-build-gcc-9.3.0.drv-0/build'
make: *** [Makefile:21209: bootstrap] Error 2                
builder for '/nix/store/nm6qkkh88b16cj4z53bi32qhvljbyh3z-gcc-9.3.0.drv' failed with exit code 2                           
building '/nix/store/crlbsvj8j46z721k0q9ip45cwnqymyxa-configd-osx-10.8.5.drv'...
cannot build derivation '/nix/store/hcqnixpmp2av1lc40w7k2kaagvv5k98p-remote_java_tools_darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cxjs5j15zpy2lx52m6jkrw36701cjpmp-bazel-rc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/viv5s79j32mgnipgwk58bjkq361arwq6-bazel_rc.patch.drv': 1 dependencies couldn't be built 
cannot build derivation '/nix/store/gpp1xxnn2apr7ql1q7kn1h74mrwgwf3q-bazel-3.3.1.drv': 1 dependencies couldn't be built   
error: build of '/nix/store/gpp1xxnn2apr7ql1q7kn1h74mrwgwf3q-bazel-3.3.1.drv' failed
```
