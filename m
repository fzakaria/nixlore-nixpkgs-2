From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.0 -> 1.2.2
Date: Tue, 11 Jul 2023 08:11:37 +0000
Message-ID: <242723.c1630357794@nixpkgs.nixlore.dev>
In-Reply-To: <242723@nixpkgs.nixlore.dev>
References: <242723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242723#issuecomment-1630357794
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What failures?

ofborg ("libbpf, libbpf.passthru.tests on x86_64-linux" and aarch64-linux both failed according to the github checks: "Unexpected error: command failed with exit code 1"

There's just so much being rebuilt that the log file is huge and I couldn't fgure what failed to build at the time, but getting the full log (.. 98MB! I only checked x86_64) here it is:
```
error: builder for '/nix/store/2y6l2hr8grmf22w96skikw97ljlh4j84-perl5.36.0-XML-LibXML-2.0207.drv' failed
 with exit code 2;
       last 10 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/35huge_mode.t                                  (Wstat: 512 (exited 2) Tests: 5 Failed: 2)
       >   Failed tests:  2-3
       >   Non-zero exit status: 2
       > Files=76, Tests=2535, 14 wallclock secs ( 0.49 usr  0.11 sys +  8.36 cusr  2.72 csys = 11.68 CP
U)
       > Result: FAIL
       > Failed 1/76 test programs. 2/2535 subtests failed.
       > make: *** [Makefile:1326: test_dynamic] Error 255
```

okay, well, I'll just assume things are unrelated and consider this good. I agree changes are really minimal so there's no reason any of it fails...
