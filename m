From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail2Ban does not spawn server when using nftables
Date: Fri, 09 Jul 2021 09:23:17 +0000
Message-ID: <129736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129736
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fail2ban server does not start when using nftables.

**To Reproduce**

1. Set `nftables.enable = true`
2. Set `fail2ban.enable = true`
3. Set `fail2ban.package = pkgs.nftables`
4. Start `fail2ban`

**Expected behavior**
Fail2ban should start correctly.


**Additional context**

```
Jul 09 11:17:12 architect systemd[14923]: fail2ban.service: Failed to locate executable /nix/store/y1i65h52zhq4y87pcsib97b9h615y4sj-nftables-0.9.8/bin/fail2ban-server: No such file or directory
Jul 09 11:17:12 architect systemd[14923]: fail2ban.service: Failed at step EXEC spawning /nix/store/y1i65h52zhq4y87pcsib97b9h615y4sj-nftables-0.9.8/bin/fail2ban-server: No such file or directory
```

**Notify maintainers**
@edolstra @lovek323 @fpletz 

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1345.9d1350d9d56 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1345.9d1350d9d56, home-manager-21.05, nixos-unstable-21.11pre299378.db6e089456c"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129736
