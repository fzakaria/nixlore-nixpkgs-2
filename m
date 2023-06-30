From: "JJ-Atkinson" <JJ-Atkinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password-gui doesn't support PAM
Date: Fri, 30 Jun 2023 22:22:26 +0000
Message-ID: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810
X-GitHub-Login: JJ-Atkinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The 1password polkit action configuration file is not placed in `/usr/share/polkit-1/actions/com.1password.1Password.policy`.

https://support.1password.com/system-authentication-linux/

### Steps To Reproduce

1. Install `_1password-gui`
2. See `ls /usr/share/polkit-1/actions/` and `/run/current-system/sw/share/polkit-1/actions/`. Neither contain the 1password policy document.

### Additional context
I've tried to figure out how to copy the file from the nix store (accessible at this path: `"${pkgs._1password-gui}/share/1password/com.1password.1Password.policy.tpl"`), but I can't seem to copy files into `/run/current-system/sw` with `system.activationScripts`. I have been able to copy the file into `/usr/share/polkit-1/actions`, but it appears that in nix polkit only looks in `/run/current-system/sw`. If anyone knows how to link the file from the nix store into the proper location in `/run/current-system/sw`, I'd be happy to make a PR that fixes this. 

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/1password-gui/default.nix#L58

### Notify maintainers

@timstott @maxeaubrey @SebTM @savannidgerinel

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.1375.9790f3242da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240810
