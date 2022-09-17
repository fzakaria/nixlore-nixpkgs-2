From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: profiles/hardened: combination of greetd and scudo memory allocator causes slowdown
Date: Sat, 17 Sep 2022 07:43:24 +0000
Message-ID: <191589.c1250022464@nixpkgs.nixlore.dev>
In-Reply-To: <191589@nixpkgs.nixlore.dev>
References: <191589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191589#issuecomment-1250022464
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scudo allocator has some [tunables](https://llvm.org/docs/ScudoHardenedAllocator.html#options) that may alleviate the issue, but I have no suggestions about what it is about greetd's allocator usage that is causing the slowdown and so which tunables may be relevant to you.  It may also be that scudo is revealing memory allocation bugs in greetd itself, in which case it may be considered an upstream bug.
