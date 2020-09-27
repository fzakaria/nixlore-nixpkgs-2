From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission daemon cannot connect to trackers on unstable channel
Date: Sun, 27 Sep 2020 02:28:52 +0000
Message-ID: <98904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98904
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Transmission daemon is unable to connect to trackers. This happened somewhere after commit `7f69fdd182ef28ae049417a2a41153640ac185c6`.

relevant transmission daemon log:
```
Call to getaddrinfo_async with no evdns_base configured. (/build/source/libtransmission/trevent.c:232)
```
edit: I believe this is caused by commit `2a49db6a89efb8825379aa2211b183f734164b31` since the daemon is able to connect to trackers again after I commented out the systemd service file hardenings introduced in that commit.

**To Reproduce**
Steps to reproduce the behavior:
1. enable transmission daemon
2. add a torrent with `trasnmission-remote -a <file>`
3. `transmission-remote -t all -i -it`

**Expected behavior**
The transmission daemon should be able to connect to tracker

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244045.1179840f9a8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-21.03pre244045.1179840f9a8, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services/torrent/transmission.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98904
