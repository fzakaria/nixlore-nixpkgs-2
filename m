From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnugrep: enable parallel build and tests
Date: Wed, 07 Jun 2023 05:09:55 +0000
Message-ID: <236229.c1579904031@nixpkgs.nixlore.dev>
In-Reply-To: <236229@nixpkgs.nixlore.dev>
References: <236229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236229#issuecomment-1579904031
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnugrep no longer hangs with the Darwin patch, but I get a test failure (Rosetta 2, macOS 13.4).

```
FAIL: stack-overflow
====================

./stack-overflow: line 31: 23183 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23195 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23208 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23220 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23233 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23245 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23257 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23270 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23285 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23300 Abort trap: 6           grep -E -f in > out 2> err
./stack-overflow: line 31: 23325 Abort trap: 6           grep -E -f in > out 2> err
stack-overflow: failed test: grep never printed "stack overflow"
FAIL stack-overflow (exit status: 1)
```

I modified the test script to cat the actual contents of `err`. It doesn’t look like this test plays very nicely with Rosetta 2. This is what it shows:

```
rosetta error: unexpectedly need to EmulateForward on a synchronous exception x86_rip=0x4303486096 arm_pc=0x4303949136 num_insts=6 inst_index=4 x86 instruction bytes: 0x6215344901283465301 0x17041981987679720769
```
