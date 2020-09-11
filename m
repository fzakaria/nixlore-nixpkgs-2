From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Crashes when displayManager.autoLogin is set
Date: Fri, 11 Sep 2020 18:03:27 +0000
Message-ID: <97795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97795
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On a cold boot, `sddm-helper` exits uncleanly, leaving a black screen.

This issue seems to have appeared on 20.03 (stable) up to the (at the time of this report) latest `nixos-unstable-small` channel. 

Running `sudo systemctl restart display-manager.service` from a different TTY will immediately load Plasma with the expected automatic login.

**To Reproduce**
Steps to reproduce the behavior:
1. Include `nixpkgs/nixos/modules/profiles/graphical.nix` as an import at the top of the system configuration
2. Enable `services.xserver.displayManager.autoLogin` and set `services.xserver.displayManager.autoLogin.user`

**Expected behavior**
Automatic login to Plasma after the Plymouth screen.

**Screenshots**
No screenshots, but here's an excerpt of the output of `systemctl -b -u display-manager.service`:

```
...
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] Starting...
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] Authenticating...
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] Preparing to converse...
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] Conversation with 1 messages
Sep 11 19:08:24 nixos sddm[812]: Authentication error: "\"System is booting up. Unprivileged users are not permitted to log in yet. Please come back later. For technical details, see pam_nologin(8).\""
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] authenticate: Authentication failure
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] returning.
Sep 11 19:08:24 nixos sddm[812]: Authentication error: "Authentication failure"
Sep 11 19:08:24 nixos sddm-helper[842]: [PAM] Ended.
Sep 11 19:08:24 nixos sddm[812]: Auth: sddm-helper exited with 1
Sep 11 19:09:24 nixos xserver-wrapper[826]: (EE) event12 - Telink Wireless Receiver: client bug: event processing lagging behind by 17ms, your system is too slow
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event2  - Power Button: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event13 - Video Bus: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event0  - Power Button: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event1  - Sleep Button: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event9  - Telink Wireless Receiver Mouse: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event11 - Telink Wireless Receiver System Control: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event12 - Telink Wireless Receiver: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event7  - HP WMI hotkeys: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) event10 - Telink Wireless Receiver Consumer Control: device removed
Sep 11 19:09:24 nixos xserver-wrapper[826]: (II) AIGLX: Suspending AIGLX clients for VT switch
Sep 11 19:11:05 nixos sddm[812]: Signal received: SIGTERM
Sep 11 19:11:05 nixos sddm[812]: Display server stopping...
Sep 11 19:11:05 nixos systemd[1]: Stopping X11 Server...
...
```

**Additional context**
Using the same configuration this issue appears on only 2 of my 3 machines. The affected ones are using Intel integrated graphics with SSDs, while the other one has an older AMD GPU and HDD. I'm unsure if this could be an issue relating to drivers (with autologin off, SDDM and X work OOTB) or the significant difference in boot times.

**Notify maintainers**
@abbradar @ttuegel 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.8, NixOS, 21.03pre243391.b38c90caa22 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(johannes): `""`
 - channels(root): `"nixos-21.03pre243391.b38c90caa22"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/97795
