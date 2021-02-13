From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 00:54:58 +0000
Message-ID: <112951.c778533261@nixpkgs.nixlore.dev>
In-Reply-To: <112951@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#issuecomment-778533261
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ortools failures are
```
W0213 00:32:35.215008  4594 clp_interface.cc:508] Caught exception in Coin LP: Bad new rownum (less than current)
F0213 00:32:35.215065  4594 lp_test.cc:31] The problem does not have an optimal solution!
*** Check failure stack trace: ***
    @     0x7ffff7f7c50d  google::LogMessage::Fail()
    @     0x7ffff7f7e96c  google::LogMessage::SendToLog()
    @     0x7ffff7f7c040  google::LogMessage::Flush()
    @     0x7ffff7f7eec9  google::LogMessageFatal::~LogMessageFatal()
    @           0x407345  operations_research::SolveAndPrint()
    @           0x407755  operations_research::RunLinearProgrammingExample()
    @           0x407f39  operations_research::RunAllExamples()
    @           0x406d3b  main
    @     0x7ffff64c6ded  __libc_start_main
    @           0x406d9a  _start
    @              (nil)  (unknown)
make: *** [makefiles/Makefile.cpp.mk:323: rcc_lp_test] Aborted (core dumped)
```
