From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Tue, 30 Nov 2021 17:55:33 +0000
Message-ID: <127066.c982878734@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-982878734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this PR didn't work at all like this, I could never make it produce any warnings even with an option that obviously doesn't have a type.

I force pushed a fix based on my previous suggested, but making sure to only throw a warning for options that aren't internal and are visible.

This now gives a couple warnings:
```
$ nix-instantiate nixos --arg configuration nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix -A system
trace: warning: Option `isoImage.volumeID' defined in `/home/infinisil/src/nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix' has no type.
trace: warning: Option `isoImage.edition' defined in `/home/infinisil/src/nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix' has no type.
trace: warning: Option `dysnomia.components' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `dysnomia.containers' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `dysnomia.extraContainerPaths' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `dysnomia.extraContainerProperties' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `dysnomia.extraModulePaths' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `dysnomia.properties' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/misc/dysnomia.nix' has no type.
trace: warning: Option `hardware.pcmcia.config' defined in `/home/infinisil/src/nixpkgs/nixos/modules/hardware/pcmcia.nix' has no type.
trace: warning: Option `security.pam.loginLimits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `services.hoogle.haskellPackages' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/development/hoogle.nix' has no type.
trace: warning: Option `services.unbound.stateDir' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/networking/unbound.nix' has no type.
trace: warning: Option `services.vsftpd.userlist' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/networking/vsftpd.nix' has no type.
trace: warning: Option `services.xserver.displayManager.session' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/x11/display-managers/default.nix' has no type.
trace: warning: Option `services.xserver.windowManager.xmonad.haskellPackages' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/x11/window-managers/xmonad.nix' has no type.
trace: warning: Option `security.pam.services.<name>.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `services.nsd.zones.<name>.children' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/networking/nsd.nix' has no type.
trace: warning: Option `specialisation.<name>.configuration' defined in `/home/infinisil/src/nixpkgs/nixos/modules/system/activation/top-level.nix' has no type.
trace: warning: Option `security.pam.services.chfn.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.loginLimits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.chpasswd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.chsh.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupadd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupdel.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupmems.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupmod.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.i3lock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.i3lock-color.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.login.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.passwd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.polkit-1.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.runuser.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.runuser-l.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.sshd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.su.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.sudo.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.systemd-user.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.useradd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.userdel.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.usermod.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.vlock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.xlock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.xscreensaver.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `services.xserver.displayManager.session' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/x11/display-managers/default.nix' has no type.
trace: warning: Option `installer.cloneConfig' defined in `/home/infinisil/src/nixpkgs/nixos/modules/profiles/clone-config.nix' has no type.
trace: warning: Option `installer.cloneConfigIncludes' defined in `/home/infinisil/src/nixpkgs/nixos/modules/profiles/clone-config.nix' has no type.
trace: warning: Option `installer.cloneConfigExtra' defined in `/home/infinisil/src/nixpkgs/nixos/modules/profiles/clone-config.nix' has no type.
```
And some more depending on which modules are included:
```
$ nix-instantiate nixos/tests/simple.nix
trace: warning: Option `virtualisation.vlans' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.writableStore' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.writableStoreUseTmpfs' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.useBootLoader' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `security.pam.services.chfn.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.loginLimits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.chpasswd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.chsh.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupadd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupdel.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupmems.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.groupmod.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.i3lock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.i3lock-color.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.login.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.passwd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.polkit-1.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.runuser.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.runuser-l.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.su.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.sudo.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.systemd-user.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.useradd.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.userdel.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.usermod.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.vlock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.xlock.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `security.pam.services.xscreensaver.limits' defined in `/home/infinisil/src/nixpkgs/nixos/modules/security/pam.nix' has no type.
trace: warning: Option `services.xserver.displayManager.session' defined in `/home/infinisil/src/nixpkgs/nixos/modules/services/x11/display-managers/default.nix' has no type.
trace: warning: Option `virtualisation.diskImage' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.diskSize' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.memorySize' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.useEFIBoot' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.graphics' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
trace: warning: Option `virtualisation.pathsInNixDB' defined in `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' has no type.
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/gwd6dk720gw0spb1xvs1h4h5ab7l2mqp-vm-test-run-simple.drv
```
