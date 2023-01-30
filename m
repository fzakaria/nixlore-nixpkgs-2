From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runCommand fails when using __structuredAttrs
Date: Mon, 30 Jan 2023 20:46:31 +0000
Message-ID: <213641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213641
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The trivial `runCommand` builder (and friends) fails on a trivial derivation when `__structuredAttrs` is set.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Build the following derivation:
```nix
runCommand "foo" {__structuredAttrs = true;} ''. .attrs.sh; mkdir ''${outputs[out]}''
```
and get this error
```
error: builder for '/nix/store/vj7a0vhacspbvfjyngqf12iq8gj9vagz-foo.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh: line 1: /setup: No such file or directory
       For full logs, run 'nix log /nix/store/vj7a0vhacspbvfjyngqf12iq8gj9vagz-foo.drv'.
```
### Expected behavior
Derivation should build, akin to
```nix
runCommand "foo" {} ''mkdir $out''
```
### Additional context
There is a partial workaround seen [here](https://github.com/NixOS/nixpkgs/blob/52b7c0e7248799e0ab9906a4157ba783995b02d1/pkgs/build-support/references-by-popularity/default.nix#L4) where `builder` is set instead of `buildCommand`, however this leaves the utility functions defined in `setup.sh` unavailable to the builder.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213641
