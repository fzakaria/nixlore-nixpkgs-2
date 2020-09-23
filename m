From: "karthikiyengar" <karthikiyengar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autorandr service config does not specify the correct kill mode
Date: Wed, 23 Sep 2020 21:13:15 +0000
Message-ID: <98592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98592
X-GitHub-Login: karthikiyengar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of autorandr 1.6, the service definition was changed per [this](https://github.com/phillipberndt/autorandr/issues/111) issue so that processed spawned by hooks aren't killed.


**To Reproduce**
Try spawning a long living process from autorandr hooks

**Expected behavior**
The processes should not be killed

**Additional context**
IIUC, this can be rectified by adding `KillMode=process` [here](https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/nixos/modules/services/misc/autorandr.nix#L40)

I would have tested and PRed this myself, but I'm not super familiar with Nix at the moment :-(

**Notify maintainers**
@globin @gnidorah

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98592
