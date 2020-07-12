From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql timeout leaves postresql dead
Date: Sun, 12 Jul 2020 12:26:23 +0000
Message-ID: <92998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92998
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Postgresql service startup can timeout and is then never restarted.

**To Reproduce**
Steps to reproduce the behavior:
1. slow startup
2. systemd kills postgresql (reason: timeout)
3. postgresql and dependencies which require it are and stay down

**Expected behavior**
Either:

1/ systemd is told to wait for postgresql (with TimeoutStartSec=0)
2/ systemd restarts postgresql (with Restart=on-failure)

1 is prefered because this way dependencies which Require=postgresql.service will eventually start


**Additional context**
Debian sets infinite startup time, with interesting comments
```ini
[Service]
Type=forking
# -: ignore startup failure (recovery might take arbitrarily long)
# the actual pg_ctl timeout is configured in pg_ctl.conf
ExecStart=-/usr/bin/pg_ctlcluster --skip-systemctl-redirect %i start
# 0 is the same as infinity, but "infinity" needs systemd 229
TimeoutStartSec=0
ExecStop=/usr/bin/pg_ctlcluster --skip-systemctl-redirect -m fast %i stop
TimeoutStopSec=1h
ExecReload=/usr/bin/pg_ctlcluster --skip-systemctl-redirect %i reload
PIDFile=/run/postgresql/%i.pid
SyslogIdentifier=postgresql@%i
# prevent OOM killer from choosing the postmaster (individual backends will
# reset the score to 0)
OOMScoreAdjust=-900
# restarting automatically will prevent "pg_ctlcluster ... stop" from working,
# so we disable it here. Also, the postmaster will restart by itself on most
# problems anyway, so it is questionable if one wants to enable external
# automatic restarts.
#Restart=on-failure
# (This should make pg_ctlcluster stop work, but doesn't:)
#RestartPreventExitStatus=SIGINT SIGTERM
```
Fedora has no timeout at all:
```
# No artificial start/stop timeout (rhbz#1525477, pgrpms#2786).
TimeoutSec=0
```
Arch does like NixOS: `TimeoutSec=120`
Gentoo waits longer: `TimeoutSec=300`
**Notify maintainers**
@thoughtpolice @danbst

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.8, NixOS, 20.03.2513.009c50976b5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2513.009c50976b5, nixos-unstable-20.09pre233124.f7c7509ecd0"`
 - channels(symphorien): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: [ postgresql ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92998
