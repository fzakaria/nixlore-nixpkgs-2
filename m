From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On the NixOS desktop install a default browser?
Date: Mon, 26 Oct 2020 03:49:48 +0000
Message-ID: <101729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101729
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Overall in the GNOME scheme of things we've polished things up to having a very basic suite of applications installed default (as per what's basically a distributor recommendation) and making things flexible with various options
* services.gnome3.core-utilities.enable
* services.gnome3.games.enable
* environment.gnome3.excludePackages (this even applies to packages that are installed via enabling another option. it would be interesting if putting a package like `evince` into `systemPackages` would instead turn on a nixos option instead of just putting it into system path only, thusly avoiding mis-configuration if a nixos module needs to exist for a specific program)

and more details on how those choices have been fine tuned https://github.com/NixOS/nixpkgs/issues/67310 and iterated on recently in https://github.com/NixOS/nixpkgs/pull/101516 https://github.com/NixOS/nixpkgs/commit/13b192749c2312683ad5db285de66f0352b67f98

But one thing inside all graphical ISO media that will remain incongruent to installed systems is... the web browser.

We have the graphical profile and installation-cd installing Firefox https://github.com/NixOS/nixpkgs/pull/47204 https://github.com/NixOS/nixpkgs/pull/20433, but if someone installs a DE like `plasma5` or `gnome3` that application will not be there. I think it's only correct if the ISO's are congruent to defaults for a deployed system (if possible). The issue here is... I don't really know the correct way to go about having a default browser installed for nixos. 

**An idea?**

An interesting idea we had for dealing with automatically installing GUI's was for flatpak recently https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktops/flatpak.nix#L19. A DE can register what GUI would be appropriate by setting it within their module (so pantheon would have appcenter and plasma would have discover). This makes sense because... really flatpak is to install graphical applications, so having a GUI automatically provisioned is nice.

I felt *borrowing* from that we could have:
```
programs.defaultBrowser = mkOption {
  type = types.enum [ 
    "firefox"
    "chromium"
    "google-chrome"
    "other-browers"
  ];
  default = [ "firefox" ];
  ... 
  # this would obfuscate things in the case of chromium needing a nixos module switched on
};

programs.enableDefaultBrowser = mkOption {
  type = types.bool;
  default = config.isDesktop; 
  # this boolean is hypothetical because we have no switch in nixos to say "this is a desktop" 
  #  (maybe enabling any desktop manager can set it internally )
  # which could be really useful in the future for having better defaults for things like
  # better power management for workstations using tlp
  ...
};

```

(I'm not sold on these names and it's clearly different from the code I linked)

`enableDefaultBrowser` will simply  provision `firefox` because that's the default selection. DE maintainers that find this choice not being correct in their environment can select a different one. And from there document in the release note that power users would probably like to disable `enableDefaultBrowser` if it's not congruent with their current browser of choice.

**Future Work**
Generally within NixOS having a switch to know what kind of system we're working with is going to be useful to enable things that are going to give users a better experience. This issue had a hypothetical `config.isDesktop` or it could be `config.roles.desktop == true`.  I got really into this issue on a thread on discourse https://discourse.nixos.org/t/why-i-switched-to-manjaro-linux/5903, where it's well known that NixOS doesn't really cater well to general users. And it also makes developers that use NixOS as a daily driver have to spend a lot of time curating optimized config for their workstations. I'd really like to see that we can have the "best of both worlds" in nixpkgs without my having to invest in making a NixOS distro to make it better.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101729
