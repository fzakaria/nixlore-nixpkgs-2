From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flaky touchpad clicks on Lenovo Thinkpad P1 after upgrade to 22.11
Date: Fri, 06 Jan 2023 08:28:19 +0000
Message-ID: <209273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209273
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since the upgrade to 22.11, the touchpad on my Thinkpad P1 has had a major regression in terms of usability. Clicks, whether by tap or by button, are only registered after two or three tries. The trackpoint buttons still work.

Navigation with the touchpad and scrolling still works as expected, though I do perceive that cursor speed to have decreased when controlled with the touchpad.

Debugging with `xev`, shows that the non-working clicks are not even registered as input events. I realize this issue doesn't have a lot of information to go on, but I'm not yet sure what information is relevant to search for.

### Steps To Reproduce

Steps to reproduce the behavior:
1. My NixOS config: https://github.com/skogsbrus/os (the relevant host is `voidm`)
2. Upgrade from 22.05 to 22.11, reboot

### Expected behavior

Clicks are registered on the first attempt.

### Additional context
```
xinput list
⎡ Virtual core pointer                    	id=2	[master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer              	id=4	[slave  pointer  (2)]
⎜   ↳ Synaptics TM3625-010                    	id=13	[slave  pointer  (2)]
⎜   ↳ TPPS/2 Elan TrackPoint                  	id=14	[slave  pointer  (2)]
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-21.05, nixos-21.05.1542.268dee84298"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209273
