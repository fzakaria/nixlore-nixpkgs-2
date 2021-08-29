From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-wide `localSystem.gcc.arch` and nondeterminism
Date: Sun, 29 Aug 2021 15:46:46 +0000
Message-ID: <136072.c907814498@nixpkgs.nixlore.dev>
In-Reply-To: <136072@nixpkgs.nixlore.dev>
References: <136072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136072#issuecomment-907814498
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal is not to hack with gcc flags to fix the issue: The `fontforge` bug is not so important to fix: it is just a few dots are misplaced by ~0.1% of character height.

Please, do not mark this ticket as resolved as soon as `fontforge` bug will be fixed.

What makes me worry is what programs like `octave` might produce different computation results depending on `localSystem.gcc.arch` too. And it is not what `nixpkgs` team can see, track down and fix. 

My proposal is to **stop** hacking with gcc flags when upstream software is not designed for that.

At least, there are FPU-wide global registers for rounding modes which can get out of sync if we compile old program with `-march=skylake`
