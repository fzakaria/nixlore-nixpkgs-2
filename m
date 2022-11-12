From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 37 -> 38, maintain, build tweaks
Date: Sat, 12 Nov 2022 15:09:22 +0000
Message-ID: <199545.c1312502326@nixpkgs.nixlore.dev>
In-Reply-To: <199545@nixpkgs.nixlore.dev>
References: <199545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199545#issuecomment-1312502326
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on darwin:

```shell
$ nix-env --option system aarch64-darwin -f /Users/macbookair/.cache/nixpkgs-review/pr-199545/nixpkgs -qaP --xml --out-path --show-trace --meta
error: cannot coerce null to a string

       at /Users/macbookair/.cache/nixpkgs-review/pr-199545/nixpkgs/pkgs/applications/science/electronics/ngspice/default.nix:44:29:

           43|     wrapProgram $out/bin/ngspice \
           44|       --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
             |                             ^
           45|   '';

       … while evaluating the attribute 'postFixup' of the derivation 'ngspice-38'

       at /Users/macbookair/.cache/nixpkgs-review/pr-199545/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'ngspice-38'
https://github.com/NixOS/nixpkgs/pull/199545 failed to build
```
