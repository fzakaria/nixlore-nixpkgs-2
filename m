From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrgb module: creates `OpenRGB.json` and `logs/` in root of filesystem
Date: Tue, 11 Apr 2023 16:03:43 +0000
Message-ID: <225762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225762
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The OpenRGB module (`services.hardware.openrgb`) puts an `OpenRGB.json` configuration file and `logs` directory in the root of the filesystem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.hardware.openrgb.enable`
2. Start the `openrgb` service
3. `ls /`

### Expected behavior
I would expect the configuration to go into `/var/lib/openrgb` or something, and logs into `/var/log`. The current behaviour is surprising and works poorly with root-as-tmpfs configurations.

### Additional context
This is the code responsible for working out where to put the OpenRGB config: https://gitlab.com/CalcProgrammer1/OpenRGB/-/blob/c7b417ed8a387bec07c731027976a05c2e5a1b7e/ResourceManager.cpp#L511 (see also https://gitlab.com/CalcProgrammer1/OpenRGB/-/blob/c7b417ed8a387bec07c731027976a05c2e5a1b7e/ResourceManager.cpp#L73)

I suspect setting $HOME or $XDG_CONFIG_HOME or even just putting $PWD as `/var/lib/openrgb` would go some way towards fixing this.

### Notify maintainers

@jonringer

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230326.5f9d1bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225762
