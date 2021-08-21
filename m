From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boto is broken when used by google-compute-engine nixpkg derivation
Date: Sat, 21 Aug 2021 00:37:26 +0000
Message-ID: <135023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135023
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Boto seems to be broken at least when brought in via the google-compute-image package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. import the `<nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>` package in a derivation.
2. attempt to build the derivation.
3. See the error: `boto-2.49.0 not supported for interpreter python3.9`

### Expected behavior

I expect the build of the derivation to succeed.

### Additional context
`--show-trace` output forthe error:
```
error: while evaluating the attribute 'buildCommand' of the derivation 'morph' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:256:10, called from undefined position:
while evaluating anonymous function at /tmp/morph-114770993/morph/eval-machines.nix:113:47, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:256:16:
while evaluating the attribute 'config.system.build.toplevel' at /home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:293:5:
while evaluating 'foldr' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:52:20, called from /home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:128:12:
while evaluating 'fold'' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:55:15, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:59:8:
while evaluating 'showWarnings' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/trivial.nix:311:28, called from /home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:125:10:
while evaluating 'foldr' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:52:20, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/trivial.nix:311:33:
while evaluating 'fold'' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:55:15, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:59:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating 'g' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:140:72, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `warnings':
while evaluating the attribute 'mergedValue' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:537:28, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/boot/systemd.nix':
while evaluating 'dischargeProperties' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:609:25, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:392:44:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:256:10, called from undefined position:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/boot/systemd.nix:905:16, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:256:16:
while evaluating 'optional' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/lists.nix:254:20, called from /home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/system/boot/systemd.nix:912:16:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating 'g' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:140:72, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:525:9:
while evaluating the option `systemd.services.google-clock-skew-daemon.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:557:5:
while evaluating 'merge' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/types.nix:393:20, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:559:59:
while evaluating 'filterAttrs' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:124:23, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/types.nix:394:35:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:125:29, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:125:18:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/types.nix:394:51, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:125:62:
while evaluating the attribute 'ExecStart' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:366:7:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/types.nix:394:86, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/attrsets.nix:366:15:
while evaluating the attribute 'optionalValue' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:569:5:
while evaluating the attribute 'values' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:650:7:
while evaluating anonymous function at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:537:28, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:537:17:
while evaluating definitions from `/home/jwall/.nix-defexpr/channels/nixpkgs/nixos/modules/virtualisation/google-compute-config.nix':
while evaluating 'dischargeProperties' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:609:25, called from /home/jwall/.nix-defexpr/channels/nixpkgs/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /home/jwall/.nix-defexpr/channels/nixpkgs/lib/types.nix:398:60:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python3.9-google-compute-engine-20190124' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'getOutput' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/attrsets.nix:486:23, called from undefined position:
while evaluating anonymous function at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:170:13, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/top-level/python-packages.nix:1193:10:
while evaluating 'makeOverridable' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/development/python-modules/boto/default.nix:1:1, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/top-level/python-packages.nix:32:37, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/development/python-modules/boto/default.nix:13:1:
while evaluating 'makeOverridable' at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/top-level/python-packages.nix:34:12:
while evaluating anonymous function at /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1, called from /nix/store/bdkai4pcfg246ji08j375ihdqxkiay9v-nixpkgs-21.11pre310022.14b0f20fa1f/nixpkgs/lib/customisation.nix:69:16:
boto-2.49.0 not supported for interpreter python3.9
```
### Notify maintainers

I'm not sure who the maintainers are.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2f8ld84racj7rycjz5j5n1qi692276zv-nix-info
copying path '/nix/store/2f8ld84racj7rycjz5j5n1qi692276zv-nix-info' from 'https://cache.nixos.org'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84-microsoft-standard, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(jwall): `"nixpkgs-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/home/jwall/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135023
