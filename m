From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.picom.refreshRate: upstream option is deprecated
Date: Wed, 01 Jun 2022 15:51:16 +0000
Message-ID: <175765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175765
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.picom.refreshRate` maps to `refresh-rate` in the picom config file, which is deprecated and causes a warning message on startup:
```
Jun 01 16:41:05 the picom[359242]: [ 01/06/22 16:41:05.831 parse_config_libconfig WARN ] The refresh-rate option has been deprecated. Please remove it from your configuration file. If you encounter any problems without this feature, please feel free to open a bug report
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.picom.enable = true;`
2. `systemctl --user status picom.service`

### Expected behavior
Since the option no longer does anything it should not be written to the config file.

### Notify maintainers

@rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.342.a634c8f6c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(ash): `"home-manager-22.05, nixos-unstable-22.11pre381914.f1c167688a6"`
 - channels(root): `"nixos-22.05.342.a634c8f6c1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175765
