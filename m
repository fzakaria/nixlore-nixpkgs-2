From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Mon, 29 Nov 2021 23:54:55 +0000
Message-ID: <147272.c982139593@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#issuecomment-982139593
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the output of rebuild now looks like this, there's a newline between the building and the switch-to-configuration for some reason, but it may actually be good because now those parts are better separated
```
building '/nix/store/sdv4ckq5b8kpnih2q10jkan7f11r8h4f-nixos-system-nixos-22.05.git.f01fe92ef7a.drv'...

updating GRUB 2 menu...
NOT restarting the following changed units: systemd-fsck@dev-disk-by-uuid-5129-5699.service, systemd-fsck@dev-disk-by-uuid-f62675e5-3847-4c11-b504-9cd80cb00e7f.service
activating the configuration...
setting up /etc...
reloading user units for user...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
```

journal output looks like
```
building Nix...
building the system configuration...
updating GRUB 2 menu...
NOT restarting the following changed units: systemd-fsck@dev-disk-by-uuid-5129-5699.service, systemd-fsck@dev-disk-by-uuid-f62675e5-3847-4c11-b504-9cd80cb00e7f.service
activating the configuration...
setting up /etc...
reloading user units for user...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
```
