From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Sun, 08 Jan 2023 08:57:44 +0000
Message-ID: <109457.c1374765745@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1374765745
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debug with `LD_DEBUG`:
```
LD_DEBUG=all passwd
...
    224612:     file=libnss_tcb.so.2 [0];  dynamically loaded by /nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib/libc.so.6 [0]
    224612:     find library=libnss_tcb.so.2 [0]; searching
    224612:      search cache=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/etc/ld.so.cache
    224612:      search path=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib             (system search path)
    224612:       trying file=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib/libnss_tcb.so.2
    224612:
    224611:
    224611:     file=libnss_tcb.so.2 [0];  dynamically loaded by /nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib/libc.so.6 [0]
    224611:     find library=libnss_tcb.so.2 [0]; searching
    224611:      search cache=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/etc/ld.so.cache
    224611:      search path=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib             (system search path)
    224611:       trying file=/nix/store/1xczacg4m01bgcqhdkh11b96cdbhim5l-glibc-2.35-224/lib/libnss_tcb.so.2
    224611:
passwd: Permission denied
passwd: пароль не изменён
...
```
