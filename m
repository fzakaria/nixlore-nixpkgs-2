From: "MintyGitOut" <MintyGitOut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sun, 05 May 2024 20:09:32 +0000
Message-ID: <103746.c2094933256@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-2094933256
X-GitHub-Login: MintyGitOut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### TL;DR
> 
> Append the following to `configuration.nix` for a workaround:
> 
> ```
> systemd.services."getty@tty1".enable = false;
> systemd.services."autovt@tty1".enable = false;
> ```
> 
> ### Details
> 
> Lines from @dasj19's logs show the issue is `gdm-wayland-session` is killed by `SIGHUP`.
> 
> ```
> May 11 17:04:08 nixos gdm-wayland-session[839]: Gdm: Running wayland session
> May 11 17:04:11 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: child (pid:839) done (signal:1)
> May 11 17:04:11 nixos gdm[804]: Gdm: GdmManager: session died with signal Hangup
> ```
> 
> To figure out the source of the `SIGHUP` I used kernel event tracing, which reveals the signal is sent by `agetty`. Indeed, there's a getty on `tty1` - in fact, gdm spawns the session on the same tty.
> 
> ```
> May 11 17:04:06 nixos systemd[1]: Started Getty on tty1.
> May 11 17:04:07 nixos gdm-autologin][820]: Gdm: GdmSessionWorker: jumping to VT 1
> ```
> 
> ... which is somehow (race?) problematic because of:
> 
> ```
> cat /nix/store/n5j5fjn60nhck658j9ab84k8n9z24n1r-systemd-247.6/example/systemd/system/getty@.service | grep TTY
> # the VT is cleared by TTYVTDisallocate
> TTYPath=/dev/%I
> TTYReset=yes
> TTYVHangup=yes
> TTYVTDisallocate=yes
> ```
> 
> **TTYVHangup=**: _Disconnect all clients which have opened the terminal device specified with TTYPath= before and after execution. Defaults to "no"._
> 
> In fact we're telling `gdm` to spawn on vt7 (but it doesn't):
> 
> https://github.com/NixOS/nixpkgs/blob/eebfe7199d9e543acea19de4af15a91ab7774e7c/pkgs/desktops/gnome/core/gdm/default.nix#L169-L171
> 
> Upstream ships its systemd unit with `Conflicts=tty1@getty.service`, which is modified by NixOS to `initialVT`: 7 in this case. Somehow we're starting on VT 1, which might have a getty spawned (thus killing the session).
> #### Fixing
> 
> As for spawning on VT1 instead of VT7: I think this might be somehow related to moving over to Wayland instead of X. Google it and you'll discover that VT1 is where most (if not all) distro's spawn GDM these days.
> 
> There's quite some history behind configuring VT7 instead of VT1, all trying to prevent `nixos-rebuild switch` from killing the graphical session: #31820 #70357
> 
> My initial 'fix' was to restore upstream configuration (an _Conflicts_ and _After_ on `getty@tty1` and `autovt@tty`) but it's not that simple: the autologin issue will then be fixed, however `nixos-rebuild switch` will kill the graphical session because _Conflicts_ works both ways: `display-manager` is stopped to be able to start `getty@tty1` (key problem: I don't understand why a getty is started during switch).
> 
> Masking `getty@tty1` and `autovt@tty1` works around both issues for me. I don't know if this is acceptable as a fix as it might have side effects: I suppose you now need to switch VT to get to a console if gdm fails to start for whatever reason.
> 
> EDIT: and it might not suffice for true multi-user setups (ie. fast user switching / secondary gnome-session on tty2)
> 
> Alternatively, getting gdm to spawn on VT7 might solve this, but that feels like X11 legacy to me (and diverts from what upstream/other distros do).
> #### On crashing
> 
> Note that `gnome-shell` tends to crash on shutdown due to an unrelated issue: [debian/patches: Avoid full meta context finalization](https://salsa.debian.org/gnome-team/gnome-shell/-/commit/6e18ad3e36#5c0d47d1346cd184fa0296c35afe0aa406f45925)
> 
> Mention: @jtojnar @hedning for visibility

Worked great for me. Thank you so much!
