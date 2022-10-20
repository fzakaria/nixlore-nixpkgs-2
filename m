From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synergy failed to start with `services.synergy.server.tls.cert` set.
Date: Thu, 20 Oct 2022 03:33:22 +0000
Message-ID: <196867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196867
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Synergy server failed to start with `services.synergy.server.tls.cert` set.

### Steps To Reproduce

Parts of the `configuration.nix`
```
    services.synergy.server.enable = true;
    services.synergy.server.tls.enable = true; #this requires 1pro license
    services.synergy.server.tls.cert = "~/.synergy/SSL/Synergy.pem";
    services.synergy.server.configFile = "/etc/synergy-server.conf";
```

After `nixos-rebuild switch`

```
$ systemctl --user status synergy-server --no-pager -l
× synergy-server.service - Synergy server
Loaded: loaded (/etc/systemd/user/synergy-server.service; enabled; preset: enabled)
Active: failed (Result: exit-code) since Thu 2022-10-20 11:17:57 CST; 1s ago
Duration: 51ms
Process: 14151 ExecStart=/nix/store/aga9941lzqs1xaqpdkyqdgd38s5lznlq-synergy-1.14.5.22/bin/synergys -c /etc/synergy-server.conf -f --enable-crypto --tls-cert=~/.synergy/SSL/Synergy.pem (code=exited, status=3)
Main PID: 14151 (code=exited, status=3)
CPU: 51ms

10月 20 11:17:57 home-server systemd[2173]: synergy-server.service: Scheduled restart job, restart counter is at 5.
10月 20 11:17:57 home-server systemd[2173]: Stopped Synergy server.
10月 20 11:17:57 home-server systemd[2173]: synergy-server.service: Start request repeated too quickly.
10月 20 11:17:57 home-server systemd[2173]: synergy-server.service: Failed with result 'exit-code'.
10月 20 11:17:57 home-server systemd[2173]: Failed to start Synergy server.

$ /nix/store/aga9941lzqs1xaqpdkyqdgd38s5lznlq-synergy-1.14.5.22/bin/synergys -c /etc/synergy-server.conf -f --enable-crypto --tls-cert=~/.synergy/SSL/Synergy.pem
synergys: unrecognized option `--tls-cert=~/.synergy/SSL/Synergy.pem'
Try `synergys --help' for more information.

$ journalctl --user -u synergy-server                                                                   3 ↵
-- No entries --
```

### Expected behavior

1. Synergy is expected to be started normally.
2. `journalctl --user -u synergy-server` should show something even if Synergy is failed to start.

### Additional context

```
$ cat flake.lock
...
    "nixpkgs": {
      "locked": {
        "lastModified": 1665580254,
        "narHash": "sha256-hO61XPkp1Hphl4HGNzj1VvDH5URt7LI6LaY/385Eul4=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f634d427b0224a5f531ea5aa10c3960ba6ec5f0f",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
...
```

### Notify maintainers

@jtrees  (Joshua Trees)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"x86_64-linux"`
- host os: `Linux 5.19.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20221012.f634d42`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.11.0`
- nixpkgs: `/nix/store/4lbmf3pbrsb0a5l4713mal64w8hp6na9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196867
