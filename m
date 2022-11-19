From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Image retention (burn in) on high-refresh-rate monitors with nvidia gpu when behind a transparent window
Date: Sat, 19 Nov 2022 15:30:43 +0000
Message-ID: <201924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201924
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a strange one: transparent windows appear to cause the image behind them to be retained by the monitor. This issue does not happen on windows, and it happens on multiple monitors - I really doubt this is a hardware issue.

Stacking transparent windows on top of each other causes the burn-in to happen much faster, and at about 5 windows it can be seen in real-time.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run nixos x86_64 with an nvidia GPU and a 144Hz + gsync display
2. open a transparent window (or a few and stack them) (e.g. alacritty)
3. wait like 5 minutes
4. see image retention of the desktop background (or the text of the terminals, etc)

### Expected behavior
Not this

### Screenshots
(N/A - it does not appear in screenshots)

### Additional context
This appears to be the same issue:

- https://ask.fedoraproject.org/t/monitor-burn-in-with-nvidia/17333

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.11 (Raccoon), 22.11.20221115.97b8d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201924
