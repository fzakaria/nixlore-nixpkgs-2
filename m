From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: init at <unversioned>
Date: Sat, 10 Jul 2021 02:04:41 +0000
Message-ID: <129696.c877538207@nixpkgs.nixlore.dev>
In-Reply-To: <129696@nixpkgs.nixlore.dev>
References: <129696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129696#issuecomment-877538207
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks [nix-darwin](https://github.com/LnL7/nix-darwin)
```
$ darwin-rebuild build
building the system configuration...
error: getting status of '/Users/marsam/code/nix-config/nixpkgs/nixos/modules/installer/tools/nixos-option': No such file or directory
(use '--show-trace' to show detailed location information)
```
darwin-rebuild build --show-trace
```
$ darwin-rebuild build --show-trace
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'darwin-system-21.11.git.ce6f17f+darwin3.007d700' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating the attribute 'activationScripts.script.text' at undefined position:
while evaluating 'g' at /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:140:72, called from /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `system.activationScripts.script.text':
while evaluating the attribute 'mergedValue' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:537:28, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/Users/marsam/code/nix-config/darwin/modules/system/activation-scripts.nix':
while evaluating 'dischargeProperties' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:609:25, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:392:44:
while evaluating the attribute 'activationScripts.applications.text' at undefined position:
while evaluating 'g' at /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:140:72, called from /Users/marsam/code/nix-config/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `system.activationScripts.applications.text':
while evaluating the attribute 'mergedValue' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:537:28, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/Users/marsam/code/nix-config/darwin/modules/system/applications.nix':
while evaluating 'dischargeProperties' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:609:25, called from /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /Users/marsam/code/nix-config/nixpkgs/lib/modules.nix:392:44:
while evaluating the attribute 'passAsFile' of the derivation 'system-applications' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating the attribute 'passAsFile' at /Users/marsam/code/nix-config/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'buildCommand' of the derivation 'home-manager' at /Users/marsam/code/nix-config/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:
while evaluating 'callPackageWith' at /Users/marsam/code/nix-config/nixpkgs/lib/customisation.nix:117:35, called from /Users/marsam/code/nix-config/home-manager/home-manager/default.nix:15:5:
while evaluating 'makeOverridable' at /Users/marsam/code/nix-config/nixpkgs/lib/customisation.nix:67:24, called from /Users/marsam/code/nix-config/nixpkgs/lib/customisation.nix:121:8:
getting status of '/Users/marsam/code/nix-config/nixpkgs/nixos/modules/installer/tools/nixos-option': No such file or directory
```
