From: "naveenkumarsangi" <naveenkumarsangi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains webstorm ide VM OPTIONS are incorrect
Date: Thu, 16 Feb 2023 16:25:45 +0000
Message-ID: <216659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216659
X-GitHub-Login: naveenkumarsangi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Environment variable for webstorm is WEBIDE_VM_OPTIONS instead of WEBSTORM_VM_OPTIONS https://www.jetbrains.com/help/webstorm/tuning-the-ide.html#6e938765

This is because https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/editors/jetbrains/linux.nix#L85 specifies `hiName` (https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/editors/jetbrains/linux.nix#L11) which is passed as `webstorm` instead of `webide`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build webstorm from nixpkgs 22.11

### Expected behavior
Generated webstorm wrapper should have WEBIDE_VM_OPTIONS instead of WEBSTORM_VM_OPTIONS defined

### Notify maintainers
@jonringer @raboof 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - channels(nk): `"home-manager, nixpkgs-22.11"`
 - nixpkgs: `/home/nk/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216659
