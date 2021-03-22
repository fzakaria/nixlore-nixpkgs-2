From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Mon, 22 Mar 2021 17:34:45 +0000
Message-ID: <117102.c804257533@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-804257533
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving it a spin as I write this. Works fine¹ although a lot of polishing is clearly still needed. Without the kwriteconfig5 command pipewire wasn't working at all, after running that and rebooting pipewire is fine.

I have two monitors in the following arrangement:
* a 24" 4K@60 screen on the top left, set to 200% scaling
* a 48" 4K@120 screen with 100% scaling, meant to be the main display

Some problems I ran into straight away:
* Plasmashell context menus flicker partially in and out of existence as the cursor moves over them (interestingly application context menus are fine), but only on the 2nd ("main") display and sometimes only when passing over an entry that opens a submenu
  * First I thought this would be caused by the refresh rate mismatch, but after setting both displays to 60Hz the problem still persists
* Context menus aren't transparent although they should (System Settings -> Workspace Behavior -> Desktop Effects -> Translucency)
  * Firefox context menus (running in xwayland apparently) do have this
* Context menu positioning is sometimes wonky (happens at least in cantata when the window is as tall as the screen and located on the unscaled monitor, possibly an application-specific bug)
* Editing the panel is hard since half of the times it loses focus and exits edit mode for no good reason
  * plasmashell also frequently crashes when attempting this
* Panel defaults to the 1st ("secondary") display
  * Like do many games from steam and the telegram-desktop image viewer. Some are fine with being dragged to the main display and will remember that on the next launch, some aren't (with various degrees of breakage from not remapping cursor positions correctly to locking up input).
* ~~Windows don't show up in the task manager in panels -- can't restore minimized windows (except by alt+tabbing, unless whatever handles that has crashed in which case good luck)~~ Fixed by #116549.
* ~~Fcitx5 isn't working in wayland-native applications~~ Fixed by #116549. IME popup positioning is wrong though
 * ~~works in xwayland applications though, and also logs that it loads a wayland module~~
* Flameshot launches but can't take screenshots
* Font rendering sometimes looks corrupted in System Settings when the window opens on the main display. This goes away when dragging the window to the (200% scaled) secondary screen and back
* Some window previews when hovering over an application in the pager flicker between correct and wrong size, possibly related to the refresh rate mismatch since it happens particularly with windows on the smaller, slower screen while the pager is on the bigger faster one.

---
¹for some value of "fine"
