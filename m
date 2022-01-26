From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 26 Jan 2022 14:08:06 +0000
Message-ID: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
SUID wrappers really shouldn't be enabled by default, unless a consumer
relies on them. So in my opinion this falls upon the desktop
environments if needed or a user to explicltly enable this if wanted.

Most desktop environments and services like CUPS already enable polkit
by default, that should really be sufficient.


###### Things done

Successfully ran the following tests:

- [x] gnome
- [x] gnome-xorg
- [x] pantheon
- [x] plasma5
- [x] sway (enabled polkit in module)
- [x] tinywl
- [x] vscodium 
- [x] xfce

Working after dropping the polkit assertion in x11server.nix

- [x] domination
- [x] ft2-clone
- [x] herbstluftwm
- [x] i3wm
- [x] keepassxc
- [x] keymap
- [x] libinput
- [x] lightdm
- [x] musescore
- [x] plasma5-systemd-start
- [x] pt2-clone
- [x] shattered-pixel-dungeon
- [x] sddm
- [x] signal-desktop
- [x] soapui
- [x] systemd
- [x] tigervnc
- [x] tuxguitar
- [x] vengi-tools
- [x] wmderland
- [x] xautolock
- [x] xmonad
- [x] xrdp
- [x] xss-lock
- [x] xterm

Unrelated failures

- enlightenment (https://hydra.nixos.org/build/165253196)
- fcitx (https://hydra.nixos.org/build/165247989)
- libresprite (https://hydra.nixos.org/build/165251332)
- teeworlds (https://hydra.nixos.org/build/165252382 timeout)
- virtualbox (package fails to build)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156858
base-commit: 071dbeb56deeb56028486048fc9062213d92135d
