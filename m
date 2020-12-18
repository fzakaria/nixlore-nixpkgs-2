From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Fri, 18 Dec 2020 15:25:52 +0000
Message-ID: <97023.c748155199@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-748155199
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Somehow, this introduces infinite recursions:
```
λ nix-build -A minecraft.tests --show-trace
error: while evaluating the attribute 'buildCommand' of the derivation 'vm-test-run-minecraft' at /opt/dev/upstream_nix/nixos/lib/testing-python.nix:60:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-test-driver-minecraft' at /opt/dev/upstream_nix/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating anonymous function at /opt/dev/upstream_nix/nixos/lib/testing-python.nix:119:22, called from undefined position:
while evaluating the attribute 'config.system.build.vm' at /opt/dev/upstream_nix/nixos/lib/eval-config.nix:64:5:
while evaluating the attribute 'config' at /opt/dev/upstream_nix/lib/modules.nix:287:9:
while evaluating 'handleCheck' at /opt/dev/upstream_nix/lib/modules.nix:242:31, called from /opt/dev/upstream_nix/lib/modules.nix:255:18:
while evaluating the attribute 'check' at undefined position:
while evaluating 'g' at /opt/dev/upstream_nix/lib/attrsets.nix:276:19, called from undefined position:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:221:72, called from /opt/dev/upstream_nix/lib/attrsets.nix:279:20:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:623:9:
while evaluating the option `_module.checks._28.check':
while evaluating the attribute 'mergedValue' at /opt/dev/upstream_nix/lib/modules.nix:657:5:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:651:9:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:750:7:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:637:28, called from /opt/dev/upstream_nix/lib/modules.nix:637:17:
while evaluating definitions from `/opt/dev/upstream_nix/nixos/modules/misc/assertions.nix':
while evaluating 'dischargeProperties' at /opt/dev/upstream_nix/lib/modules.nix:709:25, called from /opt/dev/upstream_nix/lib/modules.nix:638:137:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:490:44:
while evaluating the attribute 'assertion' at /opt/dev/upstream_nix/nixos/modules/services/x11/display-managers/default.nix:369:9:
while evaluating the attribute 'displayManager.autoLogin.user' at undefined position:
while evaluating 'g' at /opt/dev/upstream_nix/lib/attrsets.nix:276:19, called from undefined position:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:221:72, called from /opt/dev/upstream_nix/lib/attrsets.nix:279:20:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:623:9:
while evaluating the option `services.xserver.displayManager.autoLogin.user':
while evaluating the attribute 'mergedValue' at /opt/dev/upstream_nix/lib/modules.nix:657:5:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:651:9:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:750:7:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:637:28, called from /opt/dev/upstream_nix/lib/modules.nix:637:17:
while evaluating definitions from `/opt/dev/upstream_nix/nixos/tests/common/auto.nix':
while evaluating 'dischargeProperties' at /opt/dev/upstream_nix/lib/modules.nix:709:25, called from /opt/dev/upstream_nix/lib/modules.nix:638:137:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:490:44:
while evaluating the attribute 'user' at undefined position:
while evaluating 'g' at /opt/dev/upstream_nix/lib/attrsets.nix:276:19, called from undefined position:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:221:72, called from /opt/dev/upstream_nix/lib/attrsets.nix:279:20:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:623:9:
while evaluating the option `test-support.displayManager.auto.user':
while evaluating the attribute 'mergedValue' at /opt/dev/upstream_nix/lib/modules.nix:657:5:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:651:9:
while evaluating the attribute 'values' at /opt/dev/upstream_nix/lib/modules.nix:750:7:
while evaluating anonymous function at /opt/dev/upstream_nix/lib/modules.nix:637:28, called from /opt/dev/upstream_nix/lib/modules.nix:637:17:
while evaluating definitions from `<unknown-file>':
while evaluating 'dischargeProperties' at /opt/dev/upstream_nix/lib/modules.nix:709:25, called from /opt/dev/upstream_nix/lib/modules.nix:638:137:
while evaluating the attribute 'value' at /opt/dev/upstream_nix/lib/modules.nix:490:44:
while evaluating the attribute 'client.config.users.users.alice' at /opt/dev/upstream_nix/nixos/lib/eval-config.nix:64:5:
infinite recursion encountered, at undefined position
```
