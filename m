From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Sun, 11 Dec 2022 16:25:49 +0000
Message-ID: <204541.c1345597471@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1345597471
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct, I use PipeWire and its PulseAudio implementation.

It's worth noting that in my case QtWebEngineProcess doesn't segfault, but rather it self-terminates with SIGABRT. It seems like it's happening during a specific call into the C++ standard library. Something is failing an assertion and the C++ standard library is then triggering a SIGABRT (Linux abort signal).
```
coredumpctl | tail
Sun 2022-12-11 11:12:12 EST  11342  1000   100 SIGABRT present  /nix/store/qp0yycrm7n2qic63bmsrys8vxnapc9sm-qtwebengine-5.15.11/libexec/QtWebEngineProcess 2.3M
```
```
Stack trace of thread 25726:
#0  0x00007fb6cf68abc7 __pthread_kill_implementation (libc.so.6 + 0x8abc7)
#1  0x00007fb6cf63db46 raise (libc.so.6 + 0x3db46)
#2  0x00007fb6cf6284b5 abort (libc.so.6 + 0x284b5) <----- This is likely where libstdc++ is triggering the SIGABRT.
#3  0x00007fb6cfaa996a _ZN9__gnu_cxx27__verbose_terminate_handlerEv.cold (libstdc++.so.6 + 0xa996a)
#4  0x00007fb6cfab4f9a _ZN10__cxxabiv111__terminateEPFvvE (libstdc++.so.6 + 0xb4f9a)
#5  0x00007fb6cfab5005 _ZSt9terminatev (libstdc++.so.6 + 0xb5005)
#6  0x00007fb6cfab5258 __cxa_throw (libstdc++.so.6 + 0xb5258)
#7  0x00007fb6cfaac1d1 _ZSt19__throw_logic_errorPKc (libstdc++.so.6 + 0xac1d1) <----- I think this is where the assertion is happening.
#8  0x00007fb6d1be2f2c n/a (libQt5WebEngineCore.so.5 + 0x11e2f2c)
#9  0x00007fb6d1be3247 n/a (libQt5WebEngineCore.so.5 + 0x11e3247)
#10 0x00007fb6d1be11af n/a (libQt5WebEngineCore.so.5 + 0x11e11af)
#11 0x00007fb6d1bd7651 n/a (libQt5WebEngineCore.so.5 + 0x11d7651)
#12 0x00007fb6d35fd623 n/a (libQt5WebEngineCore.so.5 + 0x2bfd623)
#13 0x00007fb6d35c7aa7 n/a (libQt5WebEngineCore.so.5 + 0x2bc7aa7)
#14 0x00007fb6d35dd412 n/a (libQt5WebEngineCore.so.5 + 0x2bdd412)
#15 0x00007fb6d35dd87c n/a (libQt5WebEngineCore.so.5 + 0x2bdd87c)
#16 0x00007fb6d358cf36 n/a (libQt5WebEngineCore.so.5 + 0x2b8cf36)
#17 0x00007fb6d35dac55 n/a (libQt5WebEngineCore.so.5 + 0x2bdac55)
#18 0x00007fb6d35b2976 n/a (libQt5WebEngineCore.so.5 + 0x2bb2976)
#19 0x00007fb6d303e743 n/a (libQt5WebEngineCore.so.5 + 0x263e743)
#20 0x00007fb6d3039821 n/a (libQt5WebEngineCore.so.5 + 0x2639821)
#21 0x00007fb6d3037420 n/a (libQt5WebEngineCore.so.5 + 0x2637420)
#22 0x00007fb6d30377d2 n/a (libQt5WebEngineCore.so.5 + 0x26377d2)
#23 0x00007fb6d1463811 _ZN15QtWebEngineCore11processMainEiPPKc (libQt5WebEngineCore.so.5 + 0xa63811)
#24 0x00000000004011b5 n/a (QtWebEngineProcess + 0x11b5)
#25 0x00007fb6cf62924e __libc_start_call_main (libc.so.6 + 0x2924e)
#26 0x00007fb6cf629309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
#27 0x0000000000401235 n/a (QtWebEngineProcess + 0x1235)
```
