From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Sun, 14 May 2023 19:05:54 +0000
Message-ID: <231062.c1546977810@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1546977810
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not eval at all on Darwin:
```

error:
       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/pkgs/top-level/all-packages.nix:4735:13:

         4734|
         4735|   espanso = callPackage ../applications/office/espanso {
             |             ^
         4736|     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation IOKit Kernel AVFoundation Carbon QTKit AVKit WebKit System;

       … while calling 'callPackageWith'

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/lib/customisation.nix:128:35:

          127|   */
          128|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          129|     let

       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/lib/customisation.nix:141:10:

          140|         # Filter out arguments that have a default value
          141|         (lib.filterAttrs (name: value: ! value)
             |          ^
          142|         # Filter out arguments that would be passed

       … while calling 'filterAttrs'

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/lib/attrsets.nix:305:5:

          304|     # The attribute set to filter
          305|     set:
             |     ^
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/lib/customisation.nix:131:15:

          130|       f = if lib.isFunction fn then fn else import fn;
          131|       fargs = lib.functionArgs f;
             |               ^
          132|

       … while calling 'functionArgs'

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/lib/trivial.nix:440:18:

          439|   */
          440|   functionArgs = f:
             |                  ^
          441|     if f ? __functor

       error: undefined variable 'System'

       at /home/raito/.cache/nixpkgs-review/pr-231062/nixpkgs/pkgs/applications/office/espanso/default.nix:94:5:

           93|     WebKit
           94|     System
             |     ^
           95|   ] ++ lib.optionals waylandSupport [
https://github.com/NixOS/nixpkgs/pull/231062 failed to build
$ git worktree prune
```
