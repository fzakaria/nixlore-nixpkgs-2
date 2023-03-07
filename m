From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grapejuice can be broken by new wine versions
Date: Tue, 07 Mar 2023 21:58:09 +0000
Message-ID: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a new version of wine is packaged, the version pointed to by the config (.config/brinkervii/grapejuice/user_settings.json) (a store link) becomes invalid. At best, this will use an old wine version, and at worst will cause the app to fail to launch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install old wine
2. Generate initial config (`grapejuice first-time-setup`)
3. Update wine
4. Run `grapejuice app`
5. Observe

### Expected behavior
The app should not crash.

### Screenshots
N/A

### Additional context
Unsure how Nix should handle this one. The *best* solution is to update the config file (which conforms to xdg), however that may be out of scope. A warning / doc would also help.

### Notify maintainers
@artturin @helium

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11.20230204.8e82401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```console
amy:~/ $ nix-shell -p nix-info --run "nix-info -m"                                          [21:56:17]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11.20230204.8e82401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

amy:~/ $
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220062
