From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 21:44:04 +0000
Message-ID: <127948.c867181892@nixpkgs.nixlore.dev>
In-Reply-To: <127948@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#issuecomment-867181892
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for digging into this and working on upgrading to the newest version so quickly :).

I just saw that Idris2 [now has its own nix derivation](https://github.com/idris-lang/Idris2/blob/master/nix/package.nix) (which started out as essentially a copy of our derivation). It would make way more sense for the package owners to maintain their own derivative, so we should probably convert ours to a stub, which will make upgrading (probably) way easier. Something like:

```
{ lib, stdenv, fetchFromGitHub, callPackage }:

let
  pname = "idris2";
  idris2-version = "0.4.0";

  gitSource = fetchFromGitHub {
    owner = "idris-lang";
    repo = "Idris2";
    rev = "v${idris2-version}";
    sha256 = "105jybjf5s0k6003qzfxchzsfcpsxip180bh3mdmi74d464d0h8g";
  };
in
  callPackage (gitSource + "/nix/package.nix") { inherit idris2-version; }
```
(plus some overrides to get `meta` correct)
I'll give it a go sometime this week, but if you want to give it a whirl before that, you'd be more than welcome.
