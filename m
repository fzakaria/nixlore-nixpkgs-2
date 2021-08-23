From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Mon, 23 Aug 2021 11:03:47 +0000
Message-ID: <134463.c903664937@nixpkgs.nixlore.dev>
In-Reply-To: <134463@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#issuecomment-903664937
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `keepDebugInfo` adapter. I used to be able to build `pkgs.keepDebugInfo (pkgs.nix.overrideAttrs (_: { }))` but now that fails with: 
```
called with unexpected argument 'mkDerivationFromStdenv', at lib/customisation.nix:79:63
```


Also seeing a case where the `override` attribute is now missing:

```
error: while evaluating 'g' at /home/andi/dev/nixos/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:140:72, called from /home/andi/dev/nixos/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `nix.package':
while evaluating the attribute 'mergedValue' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:537:28, called from /home/andi/dev/nixos/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/etc/nixos/common.nix':
while evaluating 'dischargeProperties' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:609:25, called from /home/andi/dev/nixos/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /home/andi/dev/nixos/nixpkgs/lib/modules.nix:392:44:
while evaluating 'enableDebugging' at /home/andi/dev/nixos/nixpkgs/pkgs/top-level/all-packages.nix:693:21, called from /etc/nixos/common.nix:35:15:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:77:32, called from /home/andi/dev/nixos/nixpkgs/pkgs/top-level/all-packages.nix:693:26:
while evaluating 'makeOverridable' at /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:67:24, called from /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:77:41:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:79:54, called from /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:69:16:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:86:29, called from /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:79:60:
while evaluating 'common' at /home/andi/dev/nixos/nixpkgs/pkgs/tools/package-management/nix/default.nix:12:3, called from /home/andi/dev/nixos/nixpkgs/lib/customisation.nix:79:63:
while evaluating 'keepDebugInfo' at /home/andi/dev/nixos/nixpkgs/pkgs/stdenv/adapters.nix:209:19, called from /home/andi/dev/nixos/nixpkgs/pkgs/top-level/all-packages.nix:693:50:
attribute 'override' missing, at /home/andi/dev/nixos/nixpkgs/pkgs/stdenv/adapters.nix:210:5

```

relevant nixos config:

```
    nix.package = pkgs.enableDebugging (pkgs.nix.overrideAttrs ({ patches, ... }: {
      patches = patches ++ [
        ./nix-segfault.patch
        ./nix-segfault-2.patch
        ./nix-remote-build.patch
        ./add-address-sanitizer.patch
      ];
      doInstallCheck = false;
      separateDebugInfo = false;
    }));
```
