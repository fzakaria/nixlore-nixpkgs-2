From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Tue, 09 Feb 2021 04:41:57 +0000
Message-ID: <106413.c775658504@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#issuecomment-775658504
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I didn't notice that bit, and it is indeed not needed on powerpc, as the derivation builds for me as is. Interestingly, I'm able to remove the autoreconfHook on aarch64 and it still builds there as well. I think updating the configure.{sub,guess} scripts is sufficient, because they are only needed at configure time.
It looks like @dezgeg added this in https://github.com/NixOS/nixpkgs/commit/c863aa384e1a6237380afffd0feaf28b48983a23 - maybe there's something I'm missing, or it's no longer needed. Judging by the commit message, he may have just been fed up after wrestling with the build ;)
