From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Sat, 24 Apr 2021 05:04:39 +0000
Message-ID: <120341.c826035566@nixpkgs.nixlore.dev>
In-Reply-To: <120341@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#issuecomment-826035566
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So 6.0.1 worked with jdk16 but 6.2.1 doesn't? I'd probably report this issue upstream, and first try if falling back to the last LTS (jdk11) ork. If it doesn't I guess we could consider `adoptopenjdk-hotspot-bin-15`.

No, 6.0.1 didn’t even try to use jdk16 when I installed it with `nix-env -iA nixpkgs.stm32cubemx`. I think the reason might be that the nixpkgs channel im my `.nix-defexpr` was still outdated. When I used `nix-env -f ~/repos/nixpkgs -iA stm32cubemx` to install my updated version, it also installed jdk16.

I’ll test your suggestions tomorrow and will report this upstream. I could imagine that their response will be to just use the bundled JRE, though.

> I also strongly oppose using the bundled JRE. I got to admit that I'm kind of surprised that it broke on the newest JRE at all, I didn't have the impression that cubemx does anything wild. Using an LTS version is probably a "good enough" solution.

Yeah, that’s weird. It’s not something inside the UI, it happens immediately on startup.
