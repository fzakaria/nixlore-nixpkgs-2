From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Midnight Commander can't connext to x11
Date: Fri, 16 Jul 2021 07:55:28 +0000
Message-ID: <130353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130353
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Midnight Commander is compiled with x11 support but it can't connext to x11, and because of that `ctrl+enter` hotkey to paste selection doesn't work under X11 session.
I debugged it a bit and it can't open x11 library [here](https://github.com/MidnightCommander/mc/blob/fa9ea0d61cc2a5f4a839fc1969da5416ab38ba98/lib/tty/x11conn.c#L136-L139) and returns `false` [here](https://github.com/MidnightCommander/mc/blob/fa9ea0d61cc2a5f4a839fc1969da5416ab38ba98/lib/tty/x11conn.c#L144)
Should it be patched somehow?

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@svanderburg 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.14-zen1, NixOS, 21.05.20210713.2a96414 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.1486.2a96414d7e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130353
