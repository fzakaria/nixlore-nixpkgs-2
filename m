From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Mon, 21 Sep 2020 12:02:18 +0000
Message-ID: <98265.c696069771@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#issuecomment-696069771
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  However, `null` values are filtered, so I'd use a simpler modification:
```nix
stdenv.mkDerivation {
  # ...
  dontStrip = if stdenv.hostPlatform.isAarch64 then true else null;
}
```
