From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Mon, 01 May 2023 10:46:58 +0000
Message-ID: <228714.c1529567913@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1529567913
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibcLocales` expands to `null` for `musl` and other non-`glibc` targes:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/228714/merge#pkgsMusl.stdenv -L
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'stdenv-linux'
         whose name attribute is located at /nix/store/55sz8bdibv3qq6saialdkkiijvsrrx0s-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'allowedRequisites' of derivation 'stdenv-linux'

         at /nix/store/55sz8bdibv3qq6saialdkkiijvsrrx0s-source/pkgs/stdenv/generic/default.nix:84:7:

           83|     lib.optionalAttrs (allowedRequisites != null) {
           84|       allowedRequisites = allowedRequisites
             |       ^
           85|         ++ defaultNativeBuildInputs ++ defaultBuildInputs;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is null while a set was expected
```

The simplest would be to probably avoid use of `.override()` and pick default locale set.
