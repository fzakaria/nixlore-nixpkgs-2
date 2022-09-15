From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: pin to openssl_1_1
Date: Thu, 15 Sep 2022 01:12:34 +0000
Message-ID: <191184.r1108389010@nixpkgs.nixlore.dev>
In-Reply-To: <191184@nixpkgs.nixlore.dev>
References: <191184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191184#pullrequestreview-1108389010
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm this currently is a problem:
```
Thread 5 ".transmission-g" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffdf7fe640 (LWP 75576)]
0x00007ffff69f4ce1 in EVP_CIPHER_CTX_set_key_length () from /nix/store/5nh3xmnx2lybwzl3p328q7b9rfh1ssyb-openssl-3.0.5/lib/libcrypto.so.3
(gdb) bt
#0  0x00007ffff69f4ce1 in EVP_CIPHER_CTX_set_key_length () from /nix/store/5nh3xmnx2lybwzl3p328q7b9rfh1ssyb-openssl-3.0.5/lib/libcrypto.so.3
#1  0x000000000047c1d4 in tr_rc4_set_key ()
#2  0x0000000000499561 in tr_cryptoEncryptInit ()
#3  0x000000000049a089 in canRead ()
#4  0x00000000004811bb in canReadWrapper ()
#5  0x00000000004a680f in UTP_ProcessIncoming(UTPSocket*, unsigned char const*, unsigned long, bool) ()
#6  0x00000000004a7510 in UTP_IsIncomingUTP ()
#7  0x0000000000465fab in tr_utpPacket ()
#8  0x0000000000465715 in event_callback ()
#9  0x00007ffff6f1b3c8 in event_process_active_single_queue () from /nix/store/c3a3v3ja9rv0byvmqvirzlyp6pch4dkn-libevent-2.1.12/lib/libevent-2.1.so.7
#10 0x00007ffff6f1bb17 in event_base_loop () from /nix/store/c3a3v3ja9rv0byvmqvirzlyp6pch4dkn-libevent-2.1.12/lib/libevent-2.1.so.7
#11 0x00000000004642e8 in libeventThreadFunc ()
#12 0x000000000044e308 in ThreadFunc ()
#13 0x00007ffff6488e86 in start_thread (arg=<optimized out>) at pthread_create.c:442
#14 0x00007ffff650fc60 in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:81
```
Pinning OpenSSL to version 1.1 fixes the crash as expected.

Reviewed-by: collares <collares@users.noreply.github.com>
