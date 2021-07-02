From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Fri, 02 Jul 2021 02:44:29 +0000
Message-ID: <124259.c872671947@nixpkgs.nixlore.dev>
In-Reply-To: <124259@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#issuecomment-872671947
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This is what I get on a checkout of master (same result on unstable):

$ nix-build -A plocate . && ldd ./result/bin/plocate
/nix/store/fxc0fm4k1mxww26qhhb2yqz16scd8ki3-plocate-1.1.7
        linux-vdso.so.1 (0x00007ffda2b9c000)
        liburing.so.2 => /nix/store/2zspd3vxdy5zbnnwx6j5r93m8nkn3dyh-liburing-2.0/lib/liburing.so.2 (0x00007fd9c6cf4000)
        libzstd.so.1 => /nix/store/jnwndjq8n8kmvrcad5ar7mhnn36y0fi1-zstd-1.5.0/lib/libzstd.so.1 (0x00007fd9c6c0b000)
        libstdc++.so.6 => /nix/store/d9mfvhvksvsx0ar8pmxwhgwd9my045rp-gcc-10.3.0-lib/lib/libstdc++.so.6 (0x00007fd9c6a36000)
        libgcc_s.so.1 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libgcc_s.so.1 (0x00007fd9c6a1c000)
        libpthread.so.0 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libpthread.so.0 (0x00007fd9c69fb000)
        libc.so.6 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libc.so.6 (0x00007fd9c6838000)
        /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/ld-linux-x86-64.so.2 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib64/ld-linux-x86-64.so.2 (0x00007fd9c6cfd000)
        libm.so.6 => /nix/store/adxc893j47gxx3xjw403zdf0liiddvw2-glibc-2.32-48/lib/libm.so.6 (0x00007fd9c66f5000)

Can you try that?
