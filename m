From: "spaceslums" <spaceslums@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: set limits does not work in Gnome
Date: Sat, 04 Jun 2022 17:45:55 +0000
Message-ID: <176273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176273
X-GitHub-Login: spaceslums
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Put this to configuration.nix
```
 security.pam.loginLimits = [
{
    domain = "*";
    type = "soft";
    item = "nofile";
    value = "4096";
  }
{
    domain = "*";
    type = "hard";
    item = "nofile";
    value = "4096";
  }
];
```
2) nixos-rebuild switch
3) reboot
4) `ulimit -a` -> default values 1024.

### Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.518.7a20c208aac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

So, I tested same configguration in NixOS 22.05 with KDE and in KDE limits is up. Bug only with Gnome environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176273
