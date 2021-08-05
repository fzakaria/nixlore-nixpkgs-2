From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/luksroot: mask device UUID in boot prompts
Date: Thu, 05 Aug 2021 19:00:54 +0000
Message-ID: <132810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132810
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Commit Message

When decrypting a partition at boot time, NixOS displays this
passphrase prompt:

    Passphrase for ${dev.device}:

...where "${dev.device}" may evaluate to, for example, "/dev/sda2",
"/dev/disk/by-partlabel/<label>", or "/dev/disk/by-partuuid/<uuid>".

The `by-partuuid` option is almost always preferrable, as it uniquely
identifies the partition that we wish to decrypt.  In which case our
boot prompt will look like this:

    Passphrase for /dev/disk/by-partuuid/f89e123d-84d3-4e62-aaa8-4fd648665b20:

There are two issues with this situation:

1. The prompt is long and unsightly
2. More importantly, it correlates a boot-time screen capture to the
   user's hard drive. That is, the UUID of a disk partition will be
   visible at boot time to bystanders who may be able to see the
   user's screen. Meanwhile, that UUID exists unencrypted on disk. An
   attacker who holds the encrypted disk as well as a screenshot of
   the boot prompt can prove that the disk belongs to the user.

The solution used here is to provide a new configuration option,
${dev.deviceDisplayName}, which will be displayed on-screen in
place of ${dev.device} during boot. (The ${dev.device} option must
still be provided as usual to identify the partition.)

# Motivation for this change

Fixes #132669

# Things done (This pull request is still a rough draft. Most scenarios not yet tested. Would appreciate any help!)

Scenarios to test:
- [ ] Tested with`deviceDisplayName==null` and using passphrase
- [ ] Tested with`deviceDisplayName!=null` and using passphrase
- [ ] Tested with`deviceDisplayName==null` and using a slow device that triggers "Waiting for" message
- [ ] Tested with`deviceDisplayName!=null` and using a slow device that triggers "Waiting for" message
- [ ] Tested with`deviceDisplayName==null` and using GPG Card
- [ ] Tested with`deviceDisplayName!=null` and using GPG Card
- [ ] Tested with`deviceDisplayName==null` and using Fido2
- [ ] Tested with`deviceDisplayName!=null` and using Fido2
Other boilerplate TODO items:
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132810
base-commit: 9c0a584a283621b7c5fa7f83945480678279ea54
