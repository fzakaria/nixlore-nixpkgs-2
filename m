From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSHD needs network-online target when listenAddress is configured
Date: Tue, 01 Dec 2020 10:21:45 +0000
Message-ID: <105570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105570
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When your `sshd` configuration has a `listenAddresses` statement, the default target of `network.target` is no longer enough since there is a possible race when the ip address is not yet available, but sshd is already starting.

Excerpt from logging:
```
Dec 01 04:44:54 vb sshd[29345]: error: Bind to port 22 on x.x.x.250 failed: Cannot assign requested address.
Dec 01 04:44:55 vb network-addresses-eth0-start[29343]: adding address x.x.x.250/24... done
```

**To Reproduce**
Steps to reproduce the behavior:
Configure `listenAddresses` and reboot. Since this is a race, it is not always apparent.
I have only noticed this race personally during (automatic) system updates.

**Expected behavior**
SSHD should wait for the addresses to be available before trying to listen.

**Additional context**
Apparently SSHD refused to implement `IP_FREEBIND` (https://bugzilla.mindrot.org/show_bug.cgi?id=2512) which could have made this problem none-existent.

I believe this could be fixed by including:
```
systemd.services.sshd.wants = [ "network-online.target" ];
systemd.services.sshd.after = [ "network-online.target" ];
```
 automatically, if (and only if) `listenAddresses` is used since this will not affect people binding to the default wildcard `*` address (but it brings other dependencies in the boot sequence and slows down the boot).
(Information taken from `man 7 systemd.special`

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11-hardened, NixOS, 20.09.2190.78dc359abf8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(jeroen): `""`
 - channels(root): `"nixos-20.09.2190.78dc359abf8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- /services/networking/ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105570
