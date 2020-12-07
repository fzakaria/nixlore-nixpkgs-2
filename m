From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall started before all users created
Date: Mon, 07 Dec 2020 01:29:07 +0000
Message-ID: <106127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106127
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The firewall systemd service is started before all users are created -- in this case nscd --
and thus the `--uid-owner` option fails.

```
firewall-start[1165]: iptables v1.8.5 (legacy): owner: Bad value for "--uid-owner" option: "nscd"
firewall-start[1165]: Try `iptables -h' or 'iptables --help' for more information.
```

**To Reproduce**

Add an iptables firewall rule with the `--uid-owner` option to `networking.firewall.extraCommands`

**Expected behavior**

Firewall started after users are created.

**Notify maintainers**

@aszlig
@edolstra
@fpletz

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2063.f900be57309 (Nightingale)`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106127
