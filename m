From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: fix tty selection
Date: Sun, 13 Dec 2026 09:03:52 +0000
Message-ID: <600496.c7669428361@nixpkgs.nixlore.dev>
In-Reply-To: <600496@nixpkgs.nixlore.dev>
References: <600496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600496#issuecomment-7669428361
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to eval – wondering how did it run for you at all?

```
       … while evaluating definitions from `/nix/store/ki5ajrg4jjawqrnrvv6mzfy7pwqbymgb-source/nixos/modules/services/display-managers/ly.nix':
       … while evaluating the attribute 'value'
         at /nix/store/ki5ajrg4jjawqrnrvv6mzfy7pwqbymgb-source/lib/types.nix:1437:11:
         1436|           inherit file;
         1437|           value = v;
             |           ^
         1438|         }) value
       … while calling the 'toString' builtin
         at /nix/store/ki5ajrg4jjawqrnrvv6mzfy7pwqbymgb-source/nixos/modules/services/display-managers/ly.nix:231:32:
          230|           StandardInput = "tty";
          231|           TTYPath = "/dev/tty${toString finalConfig.tty}";
             |                                ^
          232|           TTYReset = "yes";
       error: attribute 'tty' missing
       at /nix/store/ki5ajrg4jjawqrnrvv6mzfy7pwqbymgb-source/nixos/modules/services/display-managers/ly.nix:231:53:
          230|           StandardInput = "tty";
          231|           TTYPath = "/dev/tty${toString finalConfig.tty}";
             |                                                     ^
          232|           TTYReset = "yes";
       note: trace involved the following derivations:
       derivation '_everything'
       derivation 'nixos-system-amity-27.05pre1140914.5845f98838c9'
```
