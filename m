From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Fri, 16 Aug 2024 10:59:06 +0000
Message-ID: <102542.c2293295044@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-2293295044
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 it's not immediately clear to me, how does the linked code solve the stated problem. It looks like a simple refactoring of some xserver-specific code. I don't see any mentions of wayland in that file. Is there any documentation for this?

For example, the original issue describes adding a new `displayServer` namespace, that would hypothetically provide a unified way to switch between X11 and Wayland for `desktop`/`displayManager`s that support both. Something along the lines of
```nix
# plasma6 and sddm support both X11 and Wayland
services.desktopManager.plasma6.enable = true;
services.displayManager.sddm.enable = true;

# Choose one
services.displayServer.xserver.enable = true;
# services.displayServer.wayland.enable = true;
```
I don't think that something like this is currently possible. Instead, you have to do something like this
```nix
services.desktopManager.plasma6.enable = true;
services.displayManager.sddm.enable = true;

# The following configuration is different for different desktop/displayManagers.

## Xserver
services.displayManager.defaultSession = "plasmax11";
services.displayManager.sddm.wayland.enable = false;

## Wayland
services.displayManager.defaultSession = "plasma";
services.displayManager.sddm.wayland.enable = true;
```
