From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Thu, 05 Oct 2023 12:29:59 +0000
Message-ID: <259156.c1748801487@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1748801487
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the comments in #243558, the SIP issue existed prior to that change. Do you see the error if you build with SIP disabled without a clang 16 stdenv? In that case, it should be using clang 13.

I disabled SIP and dug into the issue. From what I can tell, `DYLD_INSERT_LIBRARIES` is really brittle. It only “works”1 for if the architectures in `test` matches those in `libredirect.dylib`. Either I also build `test` as a fat binary, or I build libredirect as arm64.

---
1 Meaning that the dyld error is gone. The install check phase still fails but in a different place.
```
Assertion failed: (testfp != NULL), function main, file test.c, line 86.
Abort trap: 6
```
