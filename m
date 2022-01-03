From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcscd: EnvironmentFile= path is not absolute in dmesg
Date: Mon, 03 Jan 2022 08:52:29 +0000
Message-ID: <153305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153305
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `services.pcscd.enable = true`, the following message appears in `dmesg`:

```
systemd[1]: /etc/systemd/system/pcscd.service:9: EnvironmentFile= path is not absolute, ignoring: ${prefix}/etc/default/pcscd
```

The literal `/etc/systemd/system/pcscd.service` file is:

```
[Unit]
Description=PC/SC Smart Card Daemon
Requires=pcscd.socket
Documentation=man:pcscd(8)

[Service]
ExecStart=/nix/store/p2p1c4ym6whmndanyq2waipvwyf2xprj-pcsclite-1.9.4-bin/sbin/pcscd --foreground --auto-exit $PCSCD_ARGS
ExecReload=/nix/store/p2p1c4ym6whmndanyq2waipvwyf2xprj-pcsclite-1.9.4-bin/sbin/pcscd --hotplug
EnvironmentFile=-${prefix}/etc/default/pcscd

[Install]
Also=pcscd.socket
```

Which is clearly wrong — I presume the `${prefix}` was intended to be replaced during the build step, but for some reason was not.

### Steps To Reproduce

Set `services.pcscd.enable = true`.

### Expected behavior

No errors related to pcscd appear in `dmesg`.

### Notify maintainers

@peterhoeg

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153305
