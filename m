From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] texlive: add new tlpdb parser [WIP]
Date: Sat, 15 May 2021 19:45:01 +0000
Message-ID: <121511.c841714704@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511#issuecomment-841714704
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is in a good state. I have chosen to follow [json-formats.txt](https://www.tug.org/texlive/devsrc/Master/tlpkg/doc/json-formats.txt) with minimal changes to be unopinionated, but I can make it an extension of the previous `pkgs.nix` and minimize the diff.

At any rate, there is enough information to generate the correct `fmtutil.cnf` and fix #101405, generate `language.dat.lua` which is currently missing, and replace the `hyphen.sed` hack with a proper solution.

I was wondering: since the JSON file is deterministically generated with a derivation (we can even add a fixed hash), can we import it from the store path, instead of having it in nixpkgs? I gather there would be issues with pure evaluation, but maybe there is an escape hatch with `fetchurl` and the likes?
