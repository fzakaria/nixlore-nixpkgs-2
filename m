From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened profile may be setting unsuitable kernel parameters?
Date: Wed, 23 Mar 2022 07:43:16 +0000
Message-ID: <90704.c1076023281@nixpkgs.nixlore.dev>
In-Reply-To: <90704@nixpkgs.nixlore.dev>
References: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704#issuecomment-1076023281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, there's lots of improvements that could be made here; most of the hardened kernel config is from back in the grsecurity days and out of date or even in some cases harmful (e.g. `BPF_JIT_ALWAYS_ON` may arguably be better security posture these days than disabling it due to the interpreter's use as ROP gadgets). [kconfig-hardened-check](https://github.com/a13xp0p0v/kconfig-hardened-check) is a good source of other ideas for tweaks here.

I meant to get to this years ago but at this point it seems unlikely I will any time soon. I'll try my best to review any PRs to improve the hardened profile's kernel config as I think it's an important part of its value-add.
