From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xquartz
Date: Thu, 13 Jul 2023 06:51:48 +0000
Message-ID: <243101.c1633664565@nixpkgs.nixlore.dev>
In-Reply-To: <243101@nixpkgs.nixlore.dev>
References: <243101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243101#issuecomment-1633664565
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got failures as well, in my case on `simavr` (aarch64-darwin):
```
nix shell nixpkgs/master#simavr
```
... and with trace:
```
error:
       … while evaluating the attribute 'buildInputs' of the derivation 'simavr-1.7'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'freeglut-3.4.0'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'libGL-23.1.3'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'handled'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/check-meta.nix:447:7:

          446|       # or, alternatively, just output a warning message.
          447|       handled =
             |       ^
          448|         {

       … while evaluating the attribute 'no'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/check-meta.nix:449:11:

          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |           ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while evaluating call site

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/check-meta.nix:449:16:

          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

       at /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/stdenv/generic/check-meta.nix:226:38:

          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let

       error: Package ‘mesa-23.1.3’ in /nix/store/yyjyms4dzwx3jpibmzil865sqz6l70s4-source/pkgs/development/libraries/mesa/default.nix:361 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
