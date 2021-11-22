From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Frequent tab crashes in `firefox-wayland`
Date: Mon, 22 Nov 2021 17:59:33 +0000
Message-ID: <147025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147025
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox tabs crash frequently in wayland. This happens with different sites, but I can reproduce it regularly with YouTube.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `firefox-wayland` to `environment.systemPackages` in NixOS configuration.
2. Ensure the following environment variable is set: MOZ_ENABLE_WAYLAND=1
3. Rebuild NixOS: `nixos-rebuild switch --upgrade`.
4. Start a wayland compositor (I have reproduced this on Sway and Plasma)
5. Start Firefox in safe mode to disable add-ons: firefox --safe-mode.
6. Navigate to YouTube (https://www.youtube.com/)
7. Hover your mouse over one of the video thumbnails.

This almost always causes the tab to crash for me, but occasionally I have to hover over a few different video thumbnails to reproduce the problem.

### Expected behavior
I expect tabs not to crash.

### Screenshots
A screenshot probably isn't helpful.

### Additional context

I verified that Firefox is running under Wayland rather than Xwayland. (My sway configuration show this in the client titlebar.)

```
$ firefox -v
Mozilla Firefox 94.0.1
```
### Notify maintainers
@taku0 
@mweinelt 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(amy): `""`
 - channels(root): `"nixos-21.11pre332033.715f6341195"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/147025
