From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable: console.font not applied; systemd-vconsole-setup fails
Date: Sun, 23 May 2021 16:27:47 +0000
Message-ID: <124170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124170
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

With recent nixos-unstable, the `console.font` setting does not seem to be applied: the font does not change during boot as it used to.

When I try to `systemctl restart systemd-vconsole-setup.service`, I get:

```
[...] systemd[1]: Starting Setup Virtual Console...
[...] systemd-vconsole-setup[1626]: sh: gzip: command not found
[...] systemd-vconsole-setup[1625]: setfont: ERROR setfont.c:58 do_loadfont: Bad character height 0
[...] systemd-vconsole-setup[1628]: sh: gzip: command not found
[...] systemd[1]: Finished Setup Virtual Console.
```
The breakage happened somewhere between 83d907fd760 and d42cd445dde.

**To Reproduce**
Steps to reproduce the behavior:
Build and boot nixos from a nixpkgs checkout at d42cd445dde or 900115a4f7f (the current nixos-unstable).

**Expected behavior**
The console font changes to the one defined by `console.font` (terminus by default) sometime at boot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124170
