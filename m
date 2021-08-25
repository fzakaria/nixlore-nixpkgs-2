From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission: systemctl reload transmission fails with Permissioned denied
Date: Wed, 25 Aug 2021 19:18:43 +0000
Message-ID: <135695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135695
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With the transmission service enabled, reloading its config fails with an error:

```
Job for transmission.service failed.
See "systemctl status transmission.service" and "journalctl -xe" for details.
```

From `systemctl status transmission`:

```
Aug 25 15:05:15 nyc systemd[3590571]: transmission.service: Changing to the requested working directory failed: Permission denied
Aug 25 15:05:15 nyc systemd[3590571]: transmission.service: Failed at step CHDIR spawning /nix/store/xs38mci2dj4isxayifazwdma1dk9w9bl-coreutils-8.32/bin/kill: Permission denied
Aug 25 15:05:15 nyc systemd[1]: transmission.service: Control process exited, code=exited, status=200/CHDIR
Aug 25 15:05:15 nyc systemd[1]: Reload failed for Transmission BitTorrent Service.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable transmission service
2. `systemctl reload transmission.service`

### Expected behavior

`reload` should finish successfully and silently, and the settings file should be reloaded by the daemon.

### Notify maintainers

@ju1m

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 21.05.2693.d5aadbefd65 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2693.d5aadbefd65, nixos-unstable-21.11pre310725.870959c7fb3"`
 - channels(aaron): `"nixpkgs-21.11pre306692.143fe598ba7"`
 - nixpkgs: `/home/aaron/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.transmission
# a list of nixos modules affected by the problem
module: ./services/torrent/transmission.nix
```

I think the fix is probably just to prefix the `ExecReload` command with `+`, so that it runs without filesystem namespacing:

```
@@ -198,7 +198,7 @@ in
            '${cfg.home}/${settingsDir}/settings.json'
         '')];
         ExecStart="${pkgs.transmission}/bin/transmission-daemon -f -g ${cfg.home}/${settingsDir}";
-        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        ExecReload = "+${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         User = cfg.user;
         Group = cfg.group;
         # Create rootDir in the host's mount namespace.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135695
