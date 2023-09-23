From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptomator: Cannot mount vault as FUSE volume
Date: Sat, 23 Sep 2023 12:21:09 +0000
Message-ID: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the vault options, vaults can only be mounted as `WebDAV (HTTP Address)`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch cryptomator
2. Go to a vault options
3. In the `Virtual Drive` tab, the `Volume Type` combo box does not contain a FUSE item

### Expected behavior
Vaults can be mounted as FUSE volumes

### Additional context
In the console output, cryptomator seems to have access to the fuse3 libs in its PATH:
```
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - java.library.path: /nix/store/gplxx8rm08abic60i4iib99pcabbdgq1-fuse-3.11.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
```

Full console output:
```
14:19:36.290 [main] INFO  o.c.common.settings.SettingsProvider - Settings loaded from /home/nicomem/.config/Cryptomator/settings.json
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - user.home: /home/nicomem
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - java.library.path: /nix/store/gplxx8rm08abic60i4iib99pcabbdgq1-fuse-3.11.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - user.language: en
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - user.region: null
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - logback.configurationFile: null
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.settingsPath: ~/.config/Cryptomator/settings.json
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.ipcSocketPath: ~/.config/Cryptomator/ipc.socket
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.integrationsWin.keychainPaths: null
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.logDir: ~/.local/share/Cryptomator/logs
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.loopbackAlias: null
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.pluginDir: ~/.local/share/Cryptomator/plugins
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.mountPointsDir: ~/.local/share/Cryptomator/mnt
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.minPwLength: null
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.appVersion: 1.9.4
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.buildNumber: nix
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.showTrayIcon: false
14:19:36.332 [main] INFO  org.cryptomator.common.Environment - cryptomator.p12Path: null
14:19:36.332 [main] INFO  o.cryptomator.launcher.Cryptomator - Starting Cryptomator 1.9.4 on Linux 6.5.4 (amd64)
14:19:36.342 [main] INFO  org.cryptomator.ipc.Server - Spawning IPC server listening on socket /home/nicomem/.config/Cryptomator/ipc.socket
14:19:36.483 [JavaFX Application Thread] INFO  o.cryptomator.launcher.Cryptomator - JavaFX runtime started after 302ms
```

### Notify maintainers
@bachp 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(nicomem): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256886
