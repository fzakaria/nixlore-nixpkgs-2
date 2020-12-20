From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Sun, 20 Dec 2020 15:10:13 +0000
Message-ID: <107086.c748619970@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748619970
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure #107253 will fix this, however this unfortunately triggers a mass rebuild for a lot of stuff...
> 
> Edit:
> 
> > cc-wrapper tests (all versions of tests.cc-wrapper-libcxx) are failing @Ericson2314 @Mic92
> 
> Nice, I'll test with the wrapper tests.

Unfortunately my PR does not fix the wrapper tests, however I still think my PR fixes compilation for 32-bit binaries.
The wrapper tests are failing because the linker is trying to include `crtbegin.o` and `-lgcc`, which both can't be found in the search paths.
