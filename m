From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Tue, 31 May 2022 12:03:57 +0000
Message-ID: <175341.c1142044807@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#issuecomment-1142044807
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] In fact, I would support just getting rid of `pkgCross`. I never liked it; the proper thing to do is invoke Nixpkgs with the `crossSystem` one wants.

So how will you do [this](https://github.com/nixos/nixpkgs/blob/d0c5f0c0b8063901b1067c7333ddf91280816cdf/pkgs/misc/arm-trusted-firmware/default.nix#L36)? `pkgsCross` is a very convenient little shortcut and is way less verbose than `import pkgs.path { crossSystem = blah; }`, not to mention that that's probably gonna be a lot more of nixpkgs evals which will probably be crappy for performance. (`pkgsCross.whatever.hello` can reuse the same nixpkgs evaluation, while `(import pkgs.path { crossSystem = "whatever"; }).hello` not so much)
