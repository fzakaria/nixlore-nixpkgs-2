From: "pgeier" <pgeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE will stuck when logging in again after using Firefox
Date: Thu, 18 Feb 2021 14:04:47 +0000
Message-ID: <108234.c781366023@nixpkgs.nixlore.dev>
In-Reply-To: <108234@nixpkgs.nixlore.dev>
References: <108234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108234#issuecomment-781366023
X-GitHub-Login: pgeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issues for firefox with KDE (and Krohnkite extension).

Removing `~/.cache/fontconfig/` did not help.

`journalctl -t xsession -r` is not very helpful - the following lines have been logged after having firefox opened for a while and then trying to use it (i.e. scrolling on a page - then it stucks):

`Feb 18 14:54:55 jimmy xsession[5708]: [02/18/21, 14:54:55:068] info: [FOCUS-EVENT] Client window blurred
Feb 18 14:54:55 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:55 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:54 jimmy xsession[5708]: [02/18/21, 14:54:54:793] info: [CHECK-UNREADS] (T4SK62KHP) Not marking C4T9PHKPC because last_read >= latest && channel is read
Feb 18 14:54:54 jimmy xsession[5708]: [02/18/21, 14:54:54:791] info: [CHECK-UNREADS] (T4SK62KHP) Checking unreads after window became focused
Feb 18 14:54:54 jimmy xsession[5708]: [02/18/21, 14:54:54:655] info: [FOCUS-EVENT] Client window focused
Feb 18 14:54:54 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:54 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:53 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:49 jimmy xsession[2251]: qml: loadLayout MonocleLayout [TileLayout,MonocleLayout]
Feb 18 14:54:31 jimmy xsession[2279]: file:///nix/store/1qzy6laf389wqq6vhpv7238yjwg7g85y-plasma-pa-5.20.5/share/kpackage/kcms/kcm_pulseaudio/contents/ui/StreamListItem.qml:3>
`

The "TileLayout.MonoclLayout" messages origin from the Krohnkite extension

The lines 
`
 Feb 18 14:54:54 jimmy xsession[5708]: [02/18/21, 14:54:54:793] info: [CHECK-UNREADS] (T4SK62KHP) Not marking C4T9PHKPC because last_read >= latest && channel is read
 Feb 18 14:54:54 jimmy xsession[5708]: [02/18/21, 14:54:54:791] info: [CHECK-UNREADS] (T4SK62KHP) Checking unreads after window became focused
`
occur very often .... but not only in relation to firefox.

Moreover somewhere in the log, GTK related messages like 
`
Feb 18 14:57:39 jimmy xsession[9587]: Gtk-Message: 14:57:39.142: Failed to load module "appmenu-gtk-module"
`
occur.
