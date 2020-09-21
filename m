From: "ayr-ton" <ayr-ton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package terraform-provider-libvirt-0.6.2 is not supported on x86_64-darwin
Date: Mon, 21 Sep 2020 14:41:32 +0000
Message-ID: <98398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98398
X-GitHub-Login: ayr-ton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
terragrunt 0.23.40 is not installable on Darwin (MacOS Catalina).

**To Reproduce**
Steps to reproduce the behavior:
1. From Darwin, run `nix-env -iA nixpkgs.terragrunt --show-trace`

**Expected behavior**
To install the package as expected

**Current behavior**
```
error: while evaluating the attribute 'postInstall' of the derivation 'terragrunt-0.23.40' at /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildCommand' of the derivation 'terraform-0.12.29' at /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/applications/networking/cluster/terraform/default.nix:87:32:
while evaluating the attribute 'passAsFile' of the derivation 'tf-plugin-env' at /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'handled' at /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:256:7:
while evaluating 'handleEvalIssue' at /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:152:38, called from /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/stdenv/generic/check-meta.nix:257:14:
Package ‘terraform-provider-libvirt-0.6.2’ in /nix/store/8d4ar6f3f37jdhvdz7n416c5ppx909ls-nixpkgs-21.03pre243854.2a14d21224f/nixpkgs/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix:47 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

Allowing UnsupportedSystem didn't fix the issue.

**Notify maintainers**
@marsam @r-ryantm @zowoq @c00w @06kellyjac @shlevy

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(user): `"nixpkgs-21.03pre243854.2a14d21224f"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- terragrunt 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98398
