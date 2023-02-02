From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarball job: more --show-trace
Date: Thu, 02 Feb 2023 18:22:39 +0000
Message-ID: <214233.c1414175633@nixpkgs.nixlore.dev>
In-Reply-To: <214233@nixpkgs.nixlore.dev>
References: <214233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214233#issuecomment-1414175633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case the log would end by:
```
generating packages.json
error:
       … while querying the derivation named 'python3.10-zipfile36-0.1.3'

       … while evaluating call site

       at /build/source/pkgs/stdenv/generic/make-derivation.nix:451:14:

          450|
          451|   validity = checkMeta { inherit meta attrs; };
             |              ^
          452|

       … while calling 'assertValidity'

       at /build/source/pkgs/stdenv/generic/check-meta.nix:381:20:

          380|
          381|   assertValidity = { meta, attrs }: let
             |                    ^
          382|       validity = checkValidity attrs;

       … while evaluating call site

       at /build/source/pkgs/stdenv/generic/check-meta.nix:382:18:

          381|   assertValidity = { meta, attrs }: let
          382|       validity = checkValidity attrs;
             |                  ^
          383|     in validity // {

       … while calling 'checkValidity'

       at /build/source/pkgs/stdenv/generic/check-meta.nix:342:19:

          341|   # Along with a boolean flag for each reason
          342|   checkValidity = attrs:
             |                   ^
          343|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … while evaluating call site

       at /build/source/pkgs/stdenv/generic/check-meta.nix:376:13:

          375|     # Please also update the type in /pkgs/top-level/config.nix alongside this.
          376|     else if hasNoMaintainers attrs then
             |             ^
          377|       { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; }

       … while calling 'hasNoMaintainers'

       at /build/source/pkgs/stdenv/generic/check-meta.nix:55:22:

           54|
           55|   hasNoMaintainers = attrs:
             |                      ^
           56|     attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;

       error: value is a set while a list was expected

       at /build/source/pkgs/stdenv/generic/check-meta.nix:56:34:

           55|   hasNoMaintainers = attrs:
           56|     attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;
             |                                  ^
           57|
build times:
user time for the shell             0m0.000s
system time for the shell           0m0.000s
user time for all child processes   0m0.000s
system time for all child processes 0m0.000s
