From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Wed, 18 Aug 2021 17:29:34 +0000
Message-ID: <134463.c901297031@nixpkgs.nixlore.dev>
In-Reply-To: <134463@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#issuecomment-901297031
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK fixed the issue. The derivation to check is `pkgsStatic.muslCross` (which is separate for stupid reasons; hope to finally get rid of that with #132343). Comparing it with `nix-diff` we see that since `stdenvNoCC` and `crossLibcStdenv` now pick up the overrides from `stdenv`, which means that Musl no longer was building the dynamic linker, which meant that the on-the-fly compilation of `iconv` was failing.

No, I am not sure why we want the dynamic build of Musl, but I didn't want to make a big behavioral change like that, so I just added `dontAddStaticConfigureFlags = true` instead.
