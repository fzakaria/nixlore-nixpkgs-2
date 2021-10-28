From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wayland by default now on KDE (??) + clock broken
Date: Thu, 28 Oct 2021 01:59:45 +0000
Message-ID: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I updated today my distribution on latest unstable (I was already on unstable before). And it turned out that many things suddently broke (the clock is broken, my `services.xserver.xkbOptions` does not work anymore (of course), Carla's software does not have anymore a "Canvas" menu, NSM can't run Carla or it gets an error, Giada also fails to connect to Jack...). I quickly realized that I was running Wayland instead of X11, while I was always running X11 before on KDE Plasma.

Moreover, the KDE clock and calendar is now broken (negative numbers+hour does not appear at all+what is this `0%2?`):

![image](https://user-images.githubusercontent.com/2164118/139172375-62d27bd5-c922-43b4-b34b-7ec5d7c59049.png)

So here are my questions:
1. is it normal that Wayland is the default now? I can't find any documentation on Wayland vs X11, and it seems a bit risky to use Wayland by default given all the bugs I encountered...
2. If yes, how can I configure X11 to be the default? (I mean in the configuration file, not by just changing at connection time)
3. How can I get the clock and calendar back?
4. Any idea why Carla, Giada and NSM are also not working properly with Wayland? (I'm using pipewire)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `  services.xserver.displayManager.sddm.enable = true; services.xserver.desktopManager.plasma5.enable = true;`
2. Upgrade the system and reboot

### Notify maintainers

@peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(me): `"nixos-unstable-21.11pre325514.a4bf4434570, home-manager, local-nixos-unstable-21.11pre304626.8ecc61c91a5, local-nixpkgs-unstable-21.11pre304920.dd98b100651, nixos-20-03-20.03.3328.6d1a044fc9f, test"`
 - channels(root): `"nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143272
