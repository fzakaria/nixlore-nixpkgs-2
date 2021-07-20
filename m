From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Proton games don't start anymore
Date: Tue, 20 Jul 2021 02:56:51 +0000
Message-ID: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't start proton games anymore since some days.

At first it helps to restart steam, but today i have the issue every time.

I haven't done a NixOS update, but there was a Steam update 7 days ago. Maybe that broke something again.

A NixOS update did not fix it.

**To Reproduce**
Steps to reproduce the behavior:
1. Start Steam
2. Start a Windows game using Proton
3. Steam says the game is started and then stopped, you don't see a window or anything

This might be the main error:
```
pressure-vessel-wrap[3305800]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[3305800]: W: "/nix/store/m7zbimzdhss9ngi5qaaarsx20n3vd4ww-libdrm-2.4.105/share/libdrm" is unlikely to appear in "/run/host"
bwrap: execvp /usr/lib/pressure-vessel/from-host/bin/pressure-vessel-adverb: No such file or directory
```

Here is the full log: https://gist.github.com/davidak/72f1632ec5b79cb230df06204774a1e6

**Workaround**

1. Search for "Steam Linux Runtime - Soldier" in your Library
2. Open it's properties
3. Go to Betas and select "previous_release"

![Screenshot from 2021-07-21 05-15-57](https://user-images.githubusercontent.com/91113/126425138-a7b1b641-68e5-42da-88af-8dbfba9c742e.png)

**Expected behavior**
Steam games start as before

**Additional context**

Pantheon Desktop, AMD Radeon RX 480 GPU

Tested games that fail to start:

- Are you ready for Valve Index?
- GemCraft - Chasing Shadows
- Borderlands Game of the Year Enhanced
- Borderlands 2
- Eternal Card Game
- STAR WARS™ Battlefront™ II
- STAR WARS™ Jedi Knight II - Jedi Outcast™
- STAR WARS™ Jedi Knight - Jedi Academy™
- Bad North
- Gothic 1
- Plants vs. Zombies GOTY Edition
- Red Faction Guerrilla Steam Edition
- Rise of Nations: Extended Edition
- Sid Meier's Civilization® IV
- Untitled Goose Game

Tested games that work:

- Age of Mythology: Extended Edition
- Counter-Strike: Global Offensive (linux native)
- Pine (native linux)

I tested the open Steam PRs, but they don't fix this issue.

https://github.com/NixOS/nixpkgs/pull/130456
https://github.com/NixOS/nixpkgs/pull/126435

**Notify maintainers**
@jagajaga @jonringer

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.1555.6b940846e99 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"home-manager-21.05, nixos-21.05.1555.6b940846e99, nixos-hardware, nixos-unstable-21.11pre302501.b59c06dc92f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130699
