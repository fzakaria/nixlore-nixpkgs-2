From: "Catvert" <Catvert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-spotify: error when playing a song at startup (at each reboot)
Date: Mon, 05 Oct 2020 06:34:18 +0000
Message-ID: <99611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99611
X-GitHub-Login: Catvert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using mopidy with mopidy-spotify, I have to restart the service to be able to play any spotify song(when mopidy is launched at startup and this at each reboot).

It seems to me that mopidy-spotify is trying to connect to spotify before the internet connection is established.

Here is the error in journal-ctl :
```
Failed to lookup 'spotify:track:5l5SMWVPhVlJOmYFzDmJvY': Session must be logged in and online to load objects: <ConnectionState.LOGGED_OUT: 0> 
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use the mopidy service with the pkgs.mopidy-spotify extensionPackages.
2. Reboot.
3. Try to play a spotify song without restarting the mopidy service.

**Expected behavior**
Being able to play spotify song directly after booting up my pc.

**Notify maintainers**
/

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(finch): `"home-manager, nixos-20.09pre237781.32b46dd897a"`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99611
