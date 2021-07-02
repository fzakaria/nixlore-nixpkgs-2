From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Fri, 02 Jul 2021 17:32:44 +0000
Message-ID: <124259.c873154131@nixpkgs.nixlore.dev>
In-Reply-To: <124259@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#issuecomment-873154131
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and contains a linker entry for liburing: 
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz -A plocate
...
$ ldd ./result/bin/plocate
	linux-vdso.so.1 (0x00007ffcea561000)
	liburing.so.2 => /nix/store/2zspd3vxdy5zbnnwx6j5r93m8nkn3dyh-liburing-2.0/lib/liburing.so.2 (0x00007f501e31b000)
	libzstd.so.1 => /nix/store/jnwndjq8n8kmvrcad5ar7mhnn36y0fi1-zstd-1.5.0/lib/libzstd.so.1 (0x00007f501e232000)
	libstdc++.so.6 => /nix/store/d9mfvhvksvsx0ar8pmxwhgwd9my045rp-gcc-10.3.0-lib/lib/libstdc++.so.6 (0x00007f501e05d000)
	libgcc_s.so.1 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libgcc_s.so.1 (0x00007f501e043000)
	libpthread.so.0 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libpthread.so.0 (0x00007f501e022000)
	libc.so.6 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libc.so.6 (0x00007f501de5f000)
	/nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/ld-linux-x86-64.so.2 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib64/ld-linux-x86-64.so.2 (0x00007f501e324000)
	libm.so.6 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libm.so.6 (0x00007f501dd1c000)
$ ./result/bin/plocate
plocate: no pattern to search for specified
```
Looks like I shouldn't have tried to cherry pick plocate into 20.09 as it doesn't work.
