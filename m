From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mouse speed changes after mouse reconnect
Date: Fri, 10 Jun 2022 13:44:43 +0000
Message-ID: <177177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177177
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The speed of the mouse cursor becomes noticeably higher after my KVM switch disconnects and reconnects my mouse on nixos-22.05.  This is a regression from nixos-21.11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Startup nixos system so it is running happily in plasma5
2. Use KVM switch to change to a different computer.  This does a USB disconnect of keyboard/mouse/audio.
3. Switch the KVM back to the nixos system.  This does a USB connect of keyboard/mouse/audio.

The mouse cursor now moves much faster than when we started.  When switching back to nixos I always go back into settings and...
1. Change the mouse setting from tick 3 to tick 4 and hit apply.
2. Change the mouse setting back to the original 3 and hit apply.
3. The mouse speed is now "correct"

### Expected behavior
I expect mouse speed to stay where I left it after a mouse reconnect.

### Screenshots
![image](https://user-images.githubusercontent.com/605072/173077375-89429765-8f58-4f2f-82ec-d05aec661c30.png)
This is the mouse speed settings dialog.  I like it at "tick 3".  In its "fast" mode I would say it behaves as if it were at tick 6 or so.

### Additional context
- This worked correctly under nixos-21.11.
- This bug appeared as soon as I upgraded nixos-22.05, and still appears after today's (10 June 2022) `nixos-rebuild switch --upgrade`.
- Relevant configuration settings:
```
services.xserver.enable = true;
services.xserver.layout = "us";
services.xserver.xkbOptions = "eurosign:e";
services.xserver.desktopManager.plasma5.enable = true;
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[goertzen@r9:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/n564hnvmn4589d6a6q9aylznk7nkvaky-bash-interactive-5.1-p16-dev
copying path '/nix/store/n564hnvmn4589d6a6q9aylznk7nkvaky-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.714.e5556c75ac0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(arma): `"nixos-20.03-20.03.1619.ab3adfe1c76, nixos-unstable-20.09pre223023.fce7562cf46"`
 - channels(root): `"nixos-22.05, unstable"`
 - channels(goertzen): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177177
