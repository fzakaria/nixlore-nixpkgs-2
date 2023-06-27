From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma desktop remains LTR even when desktop locale uses RTL script because qt5-qttranslations is not available by default
Date: Tue, 27 Jun 2023 10:45:20 +0000
Message-ID: <240101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240101
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As described in the long title; Package `qt5-qttranslations` is responsible for providing Qt applications necessary aspects to render Plasma and the applications RTL when the desktop locale is set to RTL (Such as Arabic), however, the package, although available in NixOS repos, is not installed by default, resulting in desktop rendering LTR with the correct language such as:
![Screenshot from 2023-06-27 14-12-21](https://github.com/NixOS/nixpkgs/assets/316734/b596d591-d5c3-482f-874f-3090d4d91925)

I've faced this issue before with Fedora, and the solution is to simply install `qt5-qttranslations` package as shown in the issue reported to Fedora KDE SIG: https://pagure.io/fedora-kde/SIG/issue/311

However, this doesn't work with NixOS. `Emily` and `K900` from Matrix channel assumes this doesn't work because of how Nix packages are containerised and that a special treatment is needed in place for this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS with Plasma.
2. Set system language  to Arabic (from Plasma Settings).
3. Restart.
4. Desktop remains LTR.

### Expected behavior
Desktop and applications direction to be RTL such as:
![fedora-screenshot](https://github.com/NixOS/nixpkgs/assets/316734/9c3bb1f2-6bea-4ff7-8fa4-b1e24d90a538)

### Screenshots
In issue description.

### Additional context
N/A

### Notify maintainers
N/A

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1139.572d2693045`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240101
