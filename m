From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Advanced sound configuration doesn't work in Plasma
Date: Wed, 29 Jun 2022 05:10:23 +0000
Message-ID: <179515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179515
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Advanced Audio settings do not work in KDE plasma.
Possible related: https://github.com/NixOS/nixpkgs/issues/47938

### Steps To Reproduce
1. Open System settings
2. Go to Audio
3. Click on Configure button.

### Expected behavior
Clicking on "Add virtual output device for simultaneous output on all local sound cards" should add a new virtual audio device to the list.

However the device is not added, and after closing session app and opening it again I noticed that both checkboxes are still un-ticked.

#### What I've tried so far
Installed `papref` (had to set `programs.dconf.enable = true;` in NixOS config to get it work) and enabled the same virtual output there. Now new virtual device appears in `pavucontrol` and I can play music through it. However Plasma wise, the device still doesn't appear in the output devices list and both checkboxes in the below screenshot remain unchecked.

### Screenshots
![image](https://user-images.githubusercontent.com/58201/176354959-5502dcf1-50ae-4b22-9948-3677983c8e1a.png)

### Notify maintainers

@thiagokokada @amjoseph-nixpkgs  (Apologies if I'm hitting the wrong ppl but mb you can tag the right ones)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.11 (Raccoon), 22.11pre388062.f2537a505d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(haizaar): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179515
