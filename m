From: "apppppppple" <apppppppple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TLP fails to find config
Date: Tue, 14 Dec 2021 13:37:36 +0000
Message-ID: <150672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150672
X-GitHub-Login: apppppppple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run tlp (with `sudo tlp bat`), I get `Error: cannot read user configuration from /etc/tlp.conf or /nix/store/3h0pbbh2zvpdv2g7dcmbc45m5iaas1c8-tlp-1.4.0/etc/default/tlp.`. Downgrading from unstable to 21.05 yields `Error: cannot read user configuration from /etc/tlp.conf or /etc/default/tlp.`
### Steps To Reproduce
1. Install tlp
2. Run tlp with `sudo tlp bat`
3. Observe result.

### Expected behavior
TLP runs normally.

### Additional context
Given #141845 it seems like it works for some, so the repro steps may not work. I don't think I've done anything weird with my config that would cause this, however.

Something worth noting is that while `/etc/tlp.conf` and `/nix/store/*-tlp-1.4.0/etc/default/tlp` don't exist, `/nix/store/*-tlp-1.4.0/etc/tlp.conf` _does_ exist, so perhaps tlp is supposed to search there but doesn't?

### Notify maintainers
@abbradar @lovesegfault

### Metadata

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(apple): `"nixos-21.05pre282015.a73020b2a15"`
 - channels(root): `"nixos-21.11pre299299.3a8d7958a61"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150672
