From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic: allowAlises -> allowAliases
Date: Sun, 07 Feb 2021 03:42:56 +0000
Message-ID: <112255.c774588152@nixpkgs.nixlore.dev>
In-Reply-To: <112255@nixpkgs.nixlore.dev>
References: <112255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112255#issuecomment-774588152
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it still breaks nix-darwin
```
$ darwin-rebuild build
building the system configuration...
error: attribute 'allowAliases' missing, at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/default.nix:156:16
(use '--show-trace' to show detailed location information)
```
darwin-rebuild build --show-trace
```
$ darwin-rebuild build --show-trace
building the system configuration...
error: while evaluating the attribute 'buildCommand' of the derivation 'darwin-system-21.03.git.06e13dd+darwin3.dca3806' at /Users/marsam/code/nix-config/darwin/modules/system/default.nix:74:7:
while evaluating the attribute 'buildCommand' of the derivation 'etc' at /Users/marsam/code/nix-config/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'concatMapStringsSep' at /Users/marsam/code/nix-config/nixpkgs/lib/strings.nix:110:5, called from /Users/marsam/code/nix-config/darwin/modules/system/etc.nix:40:11:
while evaluating anonymous function at /Users/marsam/code/nix-config/darwin/modules/system/etc.nix:40:37, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:139:72, called from /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `environment.etc.bashrc.source':
while evaluating the attribute 'mergedValue' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:544:5:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:546:17, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:546:12:
while evaluating 'check' at /Users/marsam/code/nix-config/nixpkgs/lib/types.nix:345:15, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:546:22:
while evaluating the attribute 'text' of the derivation 'etc-bashrc' at /Users/marsam/code/nix-config/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'text' at undefined position:
while evaluating 'g' at /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:139:72, called from /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `environment.etc.bashrc.text':
while evaluating the attribute 'mergedValue' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:544:5:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:637:7:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:524:28, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:524:17:
while evaluating definitions from `/Users/marsam/code/nix-config/darwin/modules/programs/bash':
while evaluating 'dischargeProperties' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:596:25, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:379:44:
while evaluating the attribute 'interactiveShellInit' at undefined position:
while evaluating 'g' at /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:139:72, called from /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `programs.bash.interactiveShellInit':
while evaluating the attribute 'mergedValue' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:544:5:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:637:7:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:524:28, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:524:17:
while evaluating definitions from `/Users/marsam/code/nix-config/darwin.nix':
while evaluating 'dischargeProperties' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:596:25, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:379:44:
while evaluating 'assertValidity' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:296:20, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:18:
while evaluating 'checkValidity' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:273:19, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:297:18:
while evaluating 'hasDeniedUnfreeLicense' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:76:28, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:280:12:
while evaluating 'hasUnfreeLicense' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:52:22, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:77:5:
while evaluating 'isUnfree' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:50:14, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:54:5:
while evaluating 'toList' at /Users/marsam/code/nix-config/nixpkgs/lib/lists.nix:283:12, called from /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/check-meta.nix:54:15:
while evaluating the attribute 'meta.license' at /Users/marsam/code/nix-config/overlays/misc.nix:36:7:
while evaluating the attribute 'lib' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/default.nix:156:7:
attribute 'allowAliases' missing, at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/default.nix:156:16
```
