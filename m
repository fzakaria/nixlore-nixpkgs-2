From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit fails to execute any commands under it
Date: Thu, 18 Aug 2022 13:01:40 +0000
Message-ID: <187278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187278
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When executing any program under polkit, they fail to launch with "ERR: cannot open display: " or similar.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install polkit
2. Execute `pkexec <any-program>` or any program which asks for elevation
3. Observe error

### Expected behavior
Polkit should launch the application as usual.

### Screenshots
N/A

### Additional context
Tried with the gnome agent, and the tty agent, both of which failed in the same way. Tried the stuff in <https://github.com/NixOS/nixpkgs/issues/18012>, which also failed.

### Notify maintainers
meta.maintainers is empty..?

### Metadata
```console
amy:~/ $ nix-shell -p nix-info --run "nix-info -m"                                
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2512.a82127cea64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(amy): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187278
