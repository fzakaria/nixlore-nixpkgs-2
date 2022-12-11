From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Sun, 11 Dec 2022 16:50:28 +0000
Message-ID: <204541.c1345602804@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1345602804
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you’re right, sorry, I misread that, it also aborts on my end.
My stack trace looks quite similar, though it is a bit shorter:

```
#0  0x00007f29a188abc7 in __pthread_kill_implementation () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#1  0x00007f29a183db46 in raise () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#2  0x00007f29a18284b5 in abort () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#3  0x00007f29a1ca996a in __gnu_cxx::__verbose_terminate_handler() [clone .cold] () from /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libstdc++.so.6
#4  0x00007f29a1cb4f9a in __cxxabiv1::__terminate(void (*)()) () from /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libstdc++.so.6
#5  0x00007f29a1cb5005 in std::terminate() () from /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libstdc++.so.6
#6  0x00007f29a1cb5258 in __cxa_throw () from /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libstdc++.so.6
#7  0x00007f29a1cac1d1 in std::__throw_logic_error(char const*) () from /nix/store/mdck89nsfisflwjv6xv8ydj7dj0sj2pn-gcc-11.3.0-lib/lib/libstdc++.so.6
#8  0x00007f29a3de2f2c in ?? () from /nix/store/qp0yycrm7n2qic63bmsrys8vxnapc9sm-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#9  0x00007ffd00000038 in ?? ()
#10 0x00007f29a5fe8f20 in ?? () from /nix/store/qp0yycrm7n2qic63bmsrys8vxnapc9sm-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#11 0x000000000208dbb0 in ?? ()
#12 0x00007ffd596a7e70 in ?? ()
#13 0x0000000001fe4ae0 in ?? ()
#14 0x0000000000000000 in ?? ()
```

How could I try to fix this? I already tried reproducing it with KDE Falkon (to see if it is a QtWebEngine or a qutebrowser bug), though I couldn’t yet reproduce it there.
