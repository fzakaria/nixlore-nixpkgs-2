From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Tue, 15 Aug 2023 10:25:41 +0000
Message-ID: <248592.c1678722881@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1678722881
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think `psmisc` is a distraction. `killall` only kills `rngd`, but not `rngtest` (which should return actual status).

`rngtest` returns `1` error code when `rngtest` detects a problem in random quality:

> rngtest: FIPS 140-2 successes: 99                                                                                                                                                                                                              
> rngtest: FIPS 140-2 failures: 1     
> FAIL rngtestjitter.sh (exit status: 1)                                                                                                                                                                                                         

```
EXIT STATUS
       ...
       1 if no errors happen, but at least one block fails the FIPS tests.
       ...
```
