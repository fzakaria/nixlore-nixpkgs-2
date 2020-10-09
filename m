From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option coredump with std::bad_alloc
Date: Fri, 09 Oct 2020 12:58:42 +0000
Message-ID: <100081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100081
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-option  coredumps with std:bad_alloc when accessing attribute sets.

**To Reproduce**
Steps to reproduce the behavior:
1.  nixos-option system.defaultChannel.value

This attribute set contains:
terminate called after throwing an instance of 'std::bad_alloc'
  what():  std::bad_alloc
Aborted (core dumped)


**Expected behavior**
A clear and concise description of what you expected to happen.

not to core dump :-)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 20.03.3011.13a15f262a2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3011.13a15f262a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

tried with upping memory to 32G. No change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100081
