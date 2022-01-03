From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Mon, 03 Jan 2022 10:14:00 +0000
Message-ID: <152667.c1003990067@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003990067
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS Monotery, we get a slightly more descriptive error message:
```
dyld[4843]: terminating because inserted dylib '/nix/store/27qmzv86dlmr9pibvmc6mb28n1f987qy-libredirect-0/lib/libredirect.dylib' could not be loaded: tried: '/nix/store/27qmzv86dlmr9pibvmc6mb28n1f987qy-libredirect-0/lib/libredirect.dylib' (mach-o file, but is an incompatible architecture (have 'arm64', need 'arm64e')), '/usr/local/lib/libredirect.dylib' (no such file), '/usr/lib/libredirect.dylib' (no such file)
dyld[4843]: tried: '/nix/store/27qmzv86dlmr9pibvmc6mb28n1f987qy-libredirect-0/lib/libredirect.dylib' (mach-o file, but is an incompatible architecture (have 'arm64', need 'arm64e')), '/usr/local/lib/libredirect.dylib' (no such file), '/usr/lib/libredirect.dylib' (no such file)
```
if we then use the system `clang`, we get
```
NIX_DEBUG=7 /usr/bin/clang -Wall -std=c99 -O3 -fPIC -ldl -shared -Wl,-install_name,$out/lib/$libName -o "$libName" libredirect.c -arch arm64e
```
and
```
DYLD_INSERT_LIBRARIES="$PWD/libredirect.dylib" NIX_REDIRECTS="/foo/bar/test=/nix/store/dwhdayp98xmpp9vzzb1qp4va1pjy65gz-coreutils-9.0/bin/true" ./test
```
succeeds.
