From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartd_warning.sh can't find sed
Date: Thu, 25 Aug 2022 19:01:51 +0000
Message-ID: <188313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188313
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
smartd fails to send an email as sed is not in its path. This is quite an issue as it fails _silently_, not warning users of potential important events.

### Steps To Reproduce
set `services.smartd.notifications.test = true`, with the service and mail enabled and configured

### Expected behavior
smartd_warning.sh should correctly execute and notify users.

### Additional context
```
Aug 25 20:55:21 xanadu smartd[145180]: Executing test of /nix/store/jvq800z9lz4rhanyvxk9xrc1dsakydi5-smartd-notify.sh to <nomailer> ...
Aug 25 20:55:21 xanadu smartd[145180]: Test of /nix/store/jvq800z9lz4rhanyvxk9xrc1dsakydi5-smartd-notify.sh to <nomailer> produced unexpected output (118 bytes) to STDOUT/STDERR:
Aug 25 20:55:21 xanadu smartd[145180]: /nix/store/2iwn0lzf58n7aqhrrzgifmvq5pwjhrm7-smartmontools-7.3/etc/smartd_warning.sh: line 125: sed: command not found
Aug 25 20:55:21 xanadu smartd[145180]: Test of /nix/store/jvq800z9lz4rhanyvxk9xrc1dsakydi5-smartd-notify.sh to <nomailer>: failed (32-bit/8-bit exit status: 32512/127)
```
### Notify maintainers
@pacien

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60-hardened1, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"agenix, home-manager, nixos, nixos-mailserver"`
 - channels(govanify): `"home-manager, nixos-mailserver, nixpkgs"`
 - nixpkgs: `/home/govanify/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188313
