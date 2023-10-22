From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autologin on sddm plasmawayland crashes on start
Date: Sun, 22 Oct 2023 14:11:25 +0000
Message-ID: <152726.c1774105888@nixpkgs.nixlore.dev>
In-Reply-To: <152726@nixpkgs.nixlore.dev>
References: <152726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152726#issuecomment-1774105888
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! This still seems to be an issue for me currently. Enabling the required settings on the `configuration.nix` file and a subsequent NixOS rebuild and reboot leads to the SDDM display manager failure to start and a blank/stuck screen. I have to change VT, manually login to shell and stop/start the display manager.

```
# Enable the KDE Plasma Desktop Environment.
 services.xserver.displayManager.sddm.enable = true;
 services.xserver.desktopManager.plasma5.enable = true;
 services.xserver.displayManager.defaultSession = "plasmawayland";

# Enable automatic login for the user.
services.xserver.displayManager.autoLogin.enable = true;
services.xserver.displayManager.autoLogin.user = "myusername";
```

OS: `NixOS 23.11 (unstable)` (upgraded from default NixOS 23.05 KDE Plasma Live ISO install)
SDDM: `0.20.0`
SDDM Greater: `0.20.0`
KDE Plasma: `5.27.8`
KDE Frameworks: `5.110.0`
Qt: `5.15.10`
