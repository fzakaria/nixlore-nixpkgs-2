From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 06 Mar 2022 06:03:32 +0000
Message-ID: <119942.c1059901668@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1059901668
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Given the feedback, are you still opposed to this PR? I would really like to avoid making the perfect stand in the way of the good, and from a user perspective this PR is purely additive (it does add more code to the implementation, but that code is structured as a `makeOverlayable` wrapper and can be skipped over when trying to understand how `mkDerivation` itself works).

The idea of soft-deprecating usage of `rec { }` has come up repeatedly over time, and `mkDerivation` is a major driver of usage of `rec { }`. If I grep through current nixpkgs master I see 19501 hits on the word `rec` and 9019 on `mkDerivation rec`, so almost half of the instances of `rec { }` in nixpkgs are trivially due to `mkDerivation`. Skimming through the results, most of the rest are due to language-specific derivation builders like `buildRustPackage`, `buildPythonApplication`, etc. and I would expect these can be upgraded to have similar behavior as this PR does for `mkDerivation`.
