From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Tue, 10 Nov 2020 03:24:50 +0000
Message-ID: <103215.c724425193@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-724425193
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a play with this. Looks like at the moment it's trying to link against libstdc++.so, passing `AM_LDFLAGS=-all-static` causes it to try to link against libstdc++.a from the wrong directory 

```
[nix-shell:~/src/test-builds/audiofile-0.3.6]$ make AM_LDFLAGS=-all-static
make  all-recursive
...
make[2]: Entering directory '/home/j/src/test-builds/audiofile-0.3.6/sfcommands'
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash ../libtool --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -Wall  -g -O2 -all-static  -o sfconvert sfconvert.o printinfo.o ../libaudiofile/libaudiofile.la
libtool: link: x86_64-unknown-linux-musl-gcc -Wall -g -O2 -static -o sfconvert sfconvert.o printinfo.o  ../libaudiofile/.libs/libaudiofile.a /nix/store/bmsy7ppz0pmcv7xc49cq4x17yvfb0wqn-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0-lib/x86_64-unknown-linux-musl/lib/../lib64/libstdc++.a
x86_64-unknown-linux-musl-gcc: error: /nix/store/bmsy7ppz0pmcv7xc49cq4x17yvfb0wqn-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0-lib/x86_64-unknown-linux-musl/lib/../lib64/libstdc++.a: No such file or directory
make[2]: *** [Makefile:320: sfconvert] Error 1
make[2]: Leaving directory '/home/j/src/test-builds/audiofile-0.3.6/sfcommands'
make[1]: *** [Makefile:408: all-recursive] Error 1
make[1]: Leaving directory '/home/j/src/test-builds/audiofile-0.3.6'
make: *** [Makefile:312: all] Error 2
```
