From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: fix optional withSpeech under darwin
Date: Wed, 16 Mar 2022 07:32:46 +0000
Message-ID: <164371.c1068820147@nixpkgs.nixlore.dev>
In-Reply-To: <164371@nixpkgs.nixlore.dev>
References: <164371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164371#issuecomment-1068820147
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, tests are failing
```
error: value is a list while a Boolean was expected

       at /nix/store/rv275s4jgm3gbvb8hxlr5pjvpi2gb27a-source/lib/strings.nix:202:13:

          201|     # String to return if condition is true
          202|     string: if cond then string else "";
             |             ^
          203|

       … while evaluating 'optionalString'

       at /nix/store/rv275s4jgm3gbvb8hxlr5pjvpi2gb27a-source/lib/strings.nix:202:5:

          201|     # String to return if condition is true
          202|     string: if cond then string else "";
             |     ^
          203|

       … from call site

       at /nix/store/rv275s4jgm3gbvb8hxlr5pjvpi2gb27a-source/pkgs/applications/misc/mob/default.nix:29:14:

           28|
           29|   preFixup = lib.optionalString withSpeech ''
             |              ^
           30|     wrapProgram $out/bin/mob \

       … while evaluating the attribute 'preFixup' of the derivation 'mob-2.6.0'

       at /nix/store/rv275s4jgm3gbvb8hxlr5pjvpi2gb27a-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while querying the derivation named 'mob-2.6.0'
error: builder for '/nix/store/82amwrgmn0c6cif9725b782xiz6mpnc2-nixpkgs-release-checks.drv' failed with exit code 1;
       last 10 log lines:
       >        … while evaluating the attribute 'preFixup' of the derivation 'mob-2.6.0'
       >
       >        at /nix/store/rv275s4jgm3gbvb8hxlr5pjvpi2gb27a-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
       >
       >           204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       >           205|       name =
       >              |       ^
       >           206|         let
       >
       >        … while querying the derivation named 'mob-2.6.0'
       For full logs, run 'nix log /nix/store/82amwrgmn0c6cif9725b782xiz6mpnc2-nixpkgs-release-checks.drv'.
Error: Process completed with exit code 1.
```
