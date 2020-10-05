From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QA ISO images
Date: Mon, 05 Oct 2020 19:18:29 +0000
Message-ID: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some amount of manual QA is needed to verify these images are in good shape. In 20.03 we had a pretty silly bug slip through and got dragged on HN :rofl: 

Even without that as encouragement this is a good idea.

The main goal is to determine the following:
> It needs to be verified that all ISO's that are using a release blocking desktop boot cleanly in their supported configurations. They must boot live when written to a USB stick with **any** of our supported methods documented in the NixOS manual.

I've drafted some criteria to look out for when testing a desktop. The version for this exact issue can be seen at this [gist](https://gist.github.com/worldofpeace/019e0b77020affbe3c3623d807f73f22).
After having testing please comment with a checklist on the items like
```markdown
- [x] Shutdown, reboot, login, logout
...
```

The following images need testing:

- [x] Plasma5 ISO
- [x] GNOME ISO

Here are links to the latest images:
https://channels.nixos.org/nixos-20.09/latest-nixos-plasma5-x86_64-linux.iso
~https://channels.nixos.org/nixos-20.09/latest-nixos-gnome-x86_64-linux.iso~

The gnome iso isn't added to the channel atm: 
You can get it from an eval of it on hydra: https://hydra.nixos.org/job/nixos/release-20.09/nixos.iso_gnome.x86_64-linux
picking a build  https://hydra.nixos.org/build/128080348
and selecting `Link` from `Build Products`.

# Remaining Q.A tasks

## Plasma
- [x] Printing https://github.com/NixOS/nixpkgs/issues/98536
- [ ] Keyboard layout configuration
  - [ ] unlocking encrypted storage volumes
  - [x] console - this is tested automatically
  - [ ] When logging in via the default login manager for a release-blocking desktop
  - [ ] After logging in to a release-blocking desktop, if the user account does not have its own keyboard layout configuration for that desktop (if there is such a user/desktop-specific configuration, it must be used when that user logs in to that desktop)
- [ ] Desktop Keyring
- [ ] User Switching?

## GNOME
- [x] configured keyboard layout (using nixos options) is used when unlocking encrypted storage volumes
- [x] Desktop Keyring

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99648
