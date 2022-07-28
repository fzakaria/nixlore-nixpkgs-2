From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Thu, 28 Jul 2022 18:24:38 +0000
Message-ID: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Use of custom home option in transmission end with error:

```
 transmission.service - Transmission BitTorrent Service
    Loaded: loaded (/etc/systemd/system/transmission.service; enabled; vendor preset: enabled)
    Active: failed (Result: exit-code) since Thu 2022-07-28 18:17:39 UTC; 2s ago
   Process: 148145 ExecStartPre=/nix/store/k0hd73xwwvwsn0hyk0x8b4nhcrkp22z3-transmission-prestart (code=exited, status=226/NAMESPACE)
        IP: 0B in, 0B out
       CPU: 1ms

ul 28 18:17:39 nixos-server systemd[1]: Starting Transmission BitTorrent Service...
ul 28 18:17:39 nixos-server systemd[148145]: transmission.service: Failed to set up mount namespacing: /run/systemd/unit-root/mnt/storage-a/private/torrent/.config/transmission-daemon: No such file or directory
ul 28 18:17:39 nixos-server systemd[148145]: transmission.service: Failed at step NAMESPACE spawning /nix/store/k0hd73xwwvwsn0hyk0x8b4nhcrkp22z3-transmission-prestart: No such file or directory
ul 28 18:17:39 nixos-server systemd[1]: transmission.service: Control process exited, code=exited, status=226/NAMESPACE
ul 28 18:17:39 nixos-server systemd[1]: transmission.service: Failed with result 'exit-code'.
ul 28 18:17:39 nixos-server systemd[1]: Failed to start Transmission BitTorrent Service.
```

Service start without set home in configuration. I tried even with 777 permission for custom directory.

Is not out of question that I done something wrong but error message is pretty hard to understand .
### Notify maintainers
@ju1m
### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.2019.d9536b9b1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183429
