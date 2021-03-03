From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Wed, 03 Mar 2021 08:02:17 +0000
Message-ID: <106587.c789520490@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-789520490
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see differences in the assembly like `add    $0x1,%eax` vs `inc    %eax` - seems like some optimization that does not deterministically trigger? CFLAGS is using -O3

Debian has seen some differences in 0.23 on i386 recently (https://tests.reproducible-builds.org/debian/rb-pkg/unstable/i386/diffoscope-results/isl.html) which look somewhat similar

The build log (`nix-build /nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv --check` vs `nix log /nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv`) seem pretty much the same - I did see a change in ordering of the CCLD calls, but I think cmake should make sure that doesn't matter, right?
