From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland crashes gdm (Gnome) on nixos-unstable
Date: Tue, 28 Mar 2023 01:55:58 +0000
Message-ID: <223458.c1486094246@nixpkgs.nixlore.dev>
In-Reply-To: <223458@nixpkgs.nixlore.dev>
References: <223458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223458#issuecomment-1486094246
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just hit the same issue. After updating to latest nixos-unstable, the boot hangs just before login screen I think this is related to #223331, at least the workaround posted there worked for me also
> 
> > The workaround for now is to rollback to mesa 22 with `hardware.opengl.mesaPackage = pkgs.mesa_22;`

Would #223331 be relevant with a machine without AMD graphics and without KDE? As, I am running Intel's build in graphics and using Gnome. 

Also, I did find a "workaround" by disabling wayland in gdm then nixos-unstable will boot.

```
	services.xserver.displayManager.gdm.enable = true;
	services.xserver.desktopManager.gnome.enable = true;
	services.xserver.displayManager.gdm.wayland = false;
```
