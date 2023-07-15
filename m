From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Sat, 15 Jul 2023 20:06:27 +0000
Message-ID: <243129.c1636875657@nixpkgs.nixlore.dev>
In-Reply-To: <243129@nixpkgs.nixlore.dev>
References: <243129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243129#issuecomment-1636875657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra log reports:
```
Test Summary Report
-------------------
t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
Files=210, Tests=3655, 312 wallclock secs ( 1.64 usr  0.33 sys + 186.28 cusr 71.28 csys = 259.53 CPU)
```
But I got a different test failing when I tried to switch to nixos-unstable (e74e684):

Details
```
perl5.36.0-SpamAssassin> ===(    2364;178  0/3  77/93  77/93   0/10  87/98  16/33   7/35 ... )===spam_pid not found: Sleeping 5 - Retry # 19
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 5 - Retry # 18
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 6 - Retry # 17
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 6 - Retry # 16
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 6 - Retry # 15
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 6 - Retry # 14
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 7 - Retry # 13
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 7 - Retry # 12
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 7 - Retry # 11
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 7 - Retry # 10
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 8 - Retry # 9
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 8 - Retry # 8
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 8 - Retry # 7
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 8 - Retry # 6
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 9 - Retry # 5
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 9 - Retry # 4
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 9 - Retry # 3
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 9 - Retry # 2
perl5.36.0-SpamAssassin> spam_pid not found: Sleeping 10 - Retry # 1
perl5.36.0-SpamAssassin> spamd start failed - Could not find a valid PID.
perl5.36.0-SpamAssassin> End Debug log -------------------
perl5.36.0-SpamAssassin> Jul 15 19:29:58.215 [8550] dbg: logger: adding facilities: all
perl5.36.0-SpamAssassin> Jul 15 19:29:58.215 [8550] dbg: logger: logging level is DBG
perl5.36.0-SpamAssassin> Jul 15 19:29:58.216 [8550] dbg: logger: successfully opened file log/spamd_unix_and_tcp.yu0ha2/d.spamd_unix_and_tcp/spamd.err.0.timestamped
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: logger: successfully added file method
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd: will perform setuids? 0
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd: socket module of choice: IO::Socket::IP 0.41, Socket 2.033, have PF_INET, have PF_INET6, using legacy Socket6::getaddrinfo, AI_ADDRCONFIG is supported
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd:  socket specification: "127.0.0.1", IP address: 127.0.0.1, port: 42474
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:29:58.217 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 1: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:29:59.217 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:29:59.217 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:29:59.218 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 2: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:00.218 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:00.218 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:00.218 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 3: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:01.219 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:01.219 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:01.219 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 4: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:02.220 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:02.220 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:02.220 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 5: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:03.221 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:03.221 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:03.221 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 6: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:04.222 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:04.222 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:04.222 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 7: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:05.223 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:05.223 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:05.223 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 8: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:06.223 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:06.223 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:06.224 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> server socket setup failed, retry 9: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> Jul 15 19:30:07.224 [8550] dbg: spamd: attempting to listen on IP addresses: 127.0.0.1, port 42474
perl5.36.0-SpamAssassin> Jul 15 19:30:07.224 [8550] dbg: spamd: creating IO::Socket::IP socket: Listen: 4096, LocalAddr: 127.0.0.1, LocalPort: 42474, Proto: tcp, ReuseAddr: 1, Type: 1, V6Only: 1
perl5.36.0-SpamAssassin> Jul 15 19:30:07.225 [8550] dbg: spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> spamd: could not create IO::Socket::IP socket on [127.0.0.1]:42474: Address already in use
perl5.36.0-SpamAssassin> End Debug log ------------------- at t/SATest.pm line 760.
perl5.36.0-SpamAssassin> Maybe you need to kill a running spamd process?
perl5.36.0-SpamAssassin> Or the start took too long. Started at 1689449397, gave up at 1689449584
perl5.36.0-SpamAssassin> ===(    2423;318  0/3  86/93  86/93   2/10  11/35  12/32  0/? )=========       Not found: flag =  X-Spam-Flag: YES at t/spamd_unix_and_tcp.t line 20.
perl5.36.0-SpamAssassin> #   Failed test at t/SATest.pm line 929.
perl5.36.0-SpamAssassin> Output can be examined in: log/spamd_unix_and_tcp.yu0ha2/d.spamd_unix_and_tcp/out.0
perl5.36.0-SpamAssassin> ===(    2451;320  0/3   7/10  14/35  17/32  0/4  0/? )==================       Not found: flag =  X-Spam-Flag: YES at t/spamd_unix_and_tcp.t line 35.
perl5.36.0-SpamAssassin> #   Failed test at t/SATest.pm line 929.
perl5.36.0-SpamAssassin> Output can be examined in: log/spamd_unix_and_tcp.yu0ha2/d.spamd_unix_and_tcp/out.5
perl5.36.0-SpamAssassin> ===(    2457;322  0/3   9/10  15/35  19/32  1/4   0/12 )================# Looks like you failed 2 tests of 10.
perl5.36.0-SpamAssassin> t/spamd_unix_and_tcp.t ............ Dubious, test returned 2 (wstat 512, 0x200)
perl5.36.0-SpamAssassin> Failed 2/10 subtests
perl5.36.0-SpamAssassin> Test Summary Report
perl5.36.0-SpamAssassin> -------------------
perl5.36.0-SpamAssassin> t/spamd_unix_and_tcp.t          (Wstat: 512 (exited 2) Tests: 10 Failed: 2)
perl5.36.0-SpamAssassin>   Failed tests:  3, 8
perl5.36.0-SpamAssassin>   Non-zero exit status: 2
perl5.36.0-SpamAssassin> Files=210, Tests=3655, 342 wallclock secs ( 2.48 usr  0.42 sys + 359.14 cusr 151.24 csys = 513.28 CPU)
perl5.36.0-SpamAssassin> Result: FAIL
perl5.36.0-SpamAssassin> Failed 1/210 test programs. 2/3655 subtests failed.
perl5.36.0-SpamAssassin> make: *** [Makefile:1493: test_dynamic] Error 255
```
And it did not re-occur when I tried building my system for a second time.

I was also unable to reproduce the error on master (29bcead8405cfe4c00085843eb372cc43837bb9d).

So it looks like sometimes the tests just fail non-deterministically.
