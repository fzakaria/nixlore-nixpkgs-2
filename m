From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] telegram-desktop crashes on startup on wayland (GNOME)
Date: Tue, 22 Dec 2020 03:46:02 +0000
Message-ID: <107367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107367
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When run under Gnome shell with Wayland, telegram segfaults immediately when starting.

```text
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
error: : cannot open
error: : cannot open
error: : cannot open
The X11 connection broke (error 2). Did the X11 server die?
fish: “telegram-desktop&” terminated by signal SIGSEGV (Address boundary error)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Start a Gnome wayland session
2. Run ``telegram-desktop`` from ``pkgs.tdesktop``

Using ``QT_QPA_PLATFORM=wayland`` works around the problem.
NixOS 20.09.2338.3d2d8f281a2.

**Expected behavior**
Telegram starts up correctly.

**Notify maintainers**
@primeos @abbradar 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [tdesktop]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107367
