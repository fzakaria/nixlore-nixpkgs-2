From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run `getcap` in steam-run (symbol lookup error: getcap: undefined symbol: cap_get_nsowner)
Date: Thu, 09 Jul 2020 15:52:27 +0000
Message-ID: <92795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92795
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

You can't run `getcap` inside steam-run (returns `getcap: symbol lookup error: getcap: undefined symbol: cap_get_nsowner`).

This makes SteamVR's vrstartup script think that no capability is set on vrcompositor-launcher which causes it to show a popup prompt on every SteamVR startup asking for superuser permissions and then an error message becasue of https://github.com/NixOS/nixpkgs/issues/69338.

**To Reproduce**
Steps to reproduce the behavior:
1. `steam-run getcap`

**Expected behavior**
A clear and concise description of what you expected to happen.

It should print usage and, when pointed at a file, the capabilities of the file.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/issues/71554

**Notify maintainers**

@abbradar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.19, NixOS, 20.09pre233323.dc80d7bc4a2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre233323.dc80d7bc4a2, nixpkgs-mozilla, nixos-stable-20.03.2310.fb6c3a6831c, nixos-unstable-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92795
