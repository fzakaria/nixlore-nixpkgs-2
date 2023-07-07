From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Fri, 07 Jul 2023 04:11:07 +0000
Message-ID: <194908.c1624673814@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#issuecomment-1624673814
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw this doesn't work for me on darwin-aarch64:

```
$ nix build  github:Enzime/nixpkgs/firefox-bin-darwin#firefox-bin --show-trace
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'firefox-bin-112.0'
         whose name attribute is located at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'buildInputs' of derivation 'firefox-bin-112.0'

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/stdenv/generic/make-derivation.nix:349:7:

          348|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          349|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          350|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       … while calling 'getOutput'

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/lib/attrsets.nix:892:23:

          891|   */
          892|   getOutput = output: pkg:
             |                       ^
          893|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while calling anonymous lambda

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/stdenv/generic/make-derivation.nix:249:13:

          248|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          249|       (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |             ^
          250|     ]

       … while calling anonymous lambda

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/lib/lists.nix:117:29:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          118|

       … from call site

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/lib/lists.nix:117:32:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          118|

       … while calling anonymous lambda

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/stdenv/generic/make-derivation.nix:216:81:

          215|   checkDependencyList = checkDependencyList' [];
          216|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                                                 ^
          217|     if lib.isDerivation dep || dep == null || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/stdenv/generic/make-derivation.nix:217:8:

          216|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
          217|     if lib.isDerivation dep || dep == null || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
             |        ^
          218|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

         at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/lib/attrsets.nix:636:5:

          635|     # Value to check.
          636|     value: value.type or null == "derivation";
             |     ^
          637|

       error: attribute 'gtk3' missing

       at /nix/store/cw47zmdcab6hd787ws7arb87j482v356-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:231:23:

          230|       nativeBuildInputs = [ makeWrapper lndir jq ];
          231|       buildInputs = [ browser.gtk3 ];
             |                       ^
          232|
```
