From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 29 Mar 2022 21:31:56 +0000
Message-ID: <160733.c1082393228@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1082393228
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I tested `native-bignum.ghc{902,922}` but never `integer-simple.ghc8107`: in fact it has been broken since the beginning (a503a020). This is strange: the `-fexternal-dynamic-refs` trick seems to work for GHC ≥ 9 only, but in the tweag blog post they were most certainly using GHC 8.10.

Anyway, if the test failing is a problem you can replace 8.10 with 9.0.2 or remove the case altogether.
