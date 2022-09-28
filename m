From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Wed, 28 Sep 2022 20:41:24 +0000
Message-ID: <187509.c1261442119@nixpkgs.nixlore.dev>
In-Reply-To: <187509@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#issuecomment-1261442119
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    24,379⏰     24,326⏳   6,620k      36iop o//tool/net/redbean.com -i test/tool/net/sha_test.lua
test/tool/net/lunix_test.lua:131: assertion failed!
test/tool/net/lunix_test.lua:169: UnixTest failed (o/tmp/o/tmp/lunix_test.57495)
stack traceback:
[C]: in function 'error'
test/tool/net/lunix_test.lua:169: in function 'main'
test/tool/net/lunix_test.lua:173: in main chunk

`make MODE= -j8 o//test/tool/net/lunix_test.lua.runs` exited with 2:
o//tool/net/redbean.com -i test/tool/net/lunix_test.lua
consumed 59,916µs wall time
ballooned to 2,676kb in size
needed 4,031us cpu (36% kernel)
caused 305 page faults (100% memcpy)
13 context switches (53% consensual)
performed 19 read and 0 write i/o operations

make: *** [build/rules.mk:95: o//test/tool/net/lunix_test.lua.runs] Error 2
make: *** Waiting for unfinished jobs....
   103,843⏰    103,571⏳   4,036k   2,505iop build/bootstrap/zipobj.com -b0x400000 -o o//tool/net/redbe>
   216,986⏰    216,619⏳  67,856k      11iop o//tool/net/redbean.com -i test/tool/net/argon2_test.lua
 1,076,038⏰  1,046,779⏳  64,928k   2,057iop o//test/libc/calls/setrlimit_test.com
```
I haven't had a chance to investigate yet.
Note: my tmp (and thus build directory) is not tmpfs, but zfs.
