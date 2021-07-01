From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Thu, 01 Jul 2021 20:08:11 +0000
Message-ID: <124259.c872517796@nixpkgs.nixlore.dev>
In-Reply-To: <124259@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#issuecomment-872517796
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I built plocate from the default.nix and it couldn't find liburing.so.1:
```
$ curl -LO https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/tools/misc/plocate/default.ni
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix
$ result/bin/plocate
plocate: error while loading shared libraries: liburing.so.1: cannot open shared object file: No such file or directory
```
Indeed, there doesn't appear to be an entry in the linker table.
```
$ ldd result/bin/plocate
	linux-vdso.so.1 (0x00007ffe3dead000)
	liburing.so.1 => not found
	libzstd.so.1 => /nix/store/30gam09v1xiz8lfghwry1cm61834lsl5-zstd-1.4.5/lib/libzstd.so.1 (0x00007fd700f21000)
	libstdc++.so.6 => /nix/store/c10296m7xgm3ksibcklb2xf48jr635x3-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007fd700d40000)
	libgcc_s.so.1 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libgcc_s.so.1 (0x00007fd700d26000)
	libpthread.so.0 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libpthread.so.0 (0x00007fd700d05000)
	libc.so.6 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6 (0x00007fd700b46000)
	/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/ld-linux-x86-64.so.2 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib64/ld-linux-x86-64.so.2 (0x00007fd700fda000)
	libm.so.6 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libm.so.6 (0x00007fd700a03000)
```
I don't see anything obviously in default.nix and liburing.so.1 is in /nix/store:
```
$ \ls /nix/store/ | grep plocate
24wairnpq6wshbdnjb0vv5hrjrrkjgr6-plocate-1.1.7/
i58lf7jq1ll62lhvdwzvchpr32fh7vzl-plocate-1.1.7.drv
x8i4pld8xrihszp07r4ii7q0q1899d8a-plocate/
ypfcd3g740j8w59rnlyn5vvk0yqr6vah-plocate.drv
$ less /nix/store/i58lf7jq1ll62lhvdwzvchpr32fh7vzl-plocate-1.1.7.drv  # /nix/store/2hml962j3mzyqchn2kw0gzm552dpry5f-liburing-0.7.drv
$ less /nix/store/2hml962j3mzyqchn2kw0gzm552dpry5f-liburing-0.7.drv  # /nix/store/jr91xav9iy628hx9f0znw7l0z6yj7j6v-liburing-0.7-lib
$ \ls /nix/store/jr91xav9iy628hx9f0znw7l0z6yj7j6v-liburing-0.7-lib/lib/liburing.so.1*
/nix/store/jr91xav9iy628hx9f0znw7l0z6yj7j6v-liburing-0.7-lib/lib/liburing.so.1
/nix/store/jr91xav9iy628hx9f0znw7l0z6yj7j6v-liburing-0.7-lib/lib/liburing.so.1.0.7
```
I wonder why it wasn't entered into the linker table?
