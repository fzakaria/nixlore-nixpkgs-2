From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Mon, 22 Mar 2021 18:38:34 +0000
Message-ID: <117102.c804300938@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-804300938
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `systemctl --user status plasma-kcminit` say?

The service started successfully, then stopped 5 min later:

```
user2@nixosb:~> systemctl --user status plasma-kcminit
● plasma-kcminit.service - KDE Config Module Initialization
     Loaded: loaded (/nix/store/82zx0kyyy8ch6h2yhhhpxya84cniap6y-plasma-workspace-5.21.1/share/systemd/user/plasma-kcminit.service; linked-runtime; vendor preset: enabled)
     Active: inactive (dead) since Mon 2021-03-22 18:51:06 CET; 1min 20s ago
    Process: 2050 ExecStart=/nix/store/82zx0kyyy8ch6h2yhhhpxya84cniap6y-plasma-workspace-5.21.1/bin/kcminit_startup (code=exited, status=0/SUCCESS)
   Main PID: 2058 (code=exited, status=0/SUCCESS)
        CPU: 11.219s

Mar 22 18:45:54 nixosb systemd[1933]: Starting KDE Config Module Initialization...
Mar 22 18:46:05 nixosb kcminit_startup[2058]: Initializing  "kcm_style" :  "kcminit_style"
Mar 22 18:46:05 nixosb kcminit_startup[2085]: /var/tmp/kcminit.XwgQhJ:0: warning: Unknown encoding: C.UTF-8
Mar 22 18:46:06 nixosb kcminit_startup[2085]:     
Mar 22 18:46:06 nixosb kcminit_startup[2058]: QDBusConnection: error: could not send signal to service "" path "//home/user2/.kde/share/config/kdeglobals" interface "org.kde.kconfig.notify" member "ConfigChanged": Invalid object path: //home/user2/.kde/share/config/kdeglobals
Mar 22 18:46:06 nixosb kcminit_startup[2058]: Initializing  "kcm_mouse" :  "kcminit_mouse"
Mar 22 18:46:06 nixosb systemd[1933]: Started KDE Config Module Initialization.
Mar 22 18:51:06 nixosb systemd[1933]: plasma-kcminit.service: Succeeded.
Mar 22 18:51:06 nixosb systemd[1933]: plasma-kcminit.service: Consumed 11.219s CPU time.
```

I got irritated by the "Unknown encoding" error.  Note that the test system has the NixOS configuration `i18n.defaultLocale = "C.UTF-8";`.  I changed that to `en_US.UTF-8` and tried again (with a fresh user account).  The waring disappears, everything else stays the same.

Regarding the PR's title change, I'd like to add that I didn't enable wayland for this tests.
