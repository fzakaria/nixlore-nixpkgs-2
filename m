From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 23 Sep 2021 14:18:49 +0000
Message-ID: <102547.c925860060@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-925860060
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found what seems to be the cause of my issue. Look at the different versions of pipewire services I have running:
```
● mightyiam-desktop
    State: degraded
     Jobs: 0 queued
   Failed: 2 units
    Since: Thu 2021-09-23 21:15:10 +07; 2min 38s ago
   CGroup: /
           ├─user.slice 
           │ └─user-1001.slice 
           │   ├─user@1001.service 
           │   │ ├─session.slice 
           │   │ │ ├─pipewire-pulse.service 
           │   │ │ │ └─3679 /nix/store/f829r6r9g8v1s2cfx5ph1mdcylpwh53k-pipewire-0.3.36-pulse/bin/pipewire-pulse
           │   │ │ ├─pipewire-media-session.service 
           │   │ │ │ └─3180 /nix/store/ap3ffk35w15vlqia815avaa9264qwgxb-pipewire-0.3.36-mediaSession/bin/pipewire-media-session
           │   │ │ └─pipewire.service 
           │   │ │   └─3179 /nix/store/7cz4k6ab3z87cgrvcjfw4193jbh6y1vz-pipewire-0.3.30/bin/pipewire
           │   │ ├─app.slice 
           │   │ │ ├─xdg-permission-store.service 
           │   │ │ │ └─4396 /nix/store/zhz0x2dfrc89c613jas8k3jyzlyahdyh-xdg-desktop-portal-1.8.1/libexec/xdg-permission-store
           │   │ │ ├─xdg-document-portal.service 
           │   │ │ │ ├─4393 /nix/store/zhz0x2dfrc89c613jas8k3jyzlyahdyh-xdg-desktop-portal-1.8.1/libexec/xdg-document-portal
           │   │ │ │ └─4401 fusermount -o rw,nosuid,nodev,fsname=portal,auto_unmount,subtype=portal -- /run/user/1001/doc
           │   │ │ ├─xdg-desktop-portal.service 
           │   │ │ │ └─4389 /nix/store/zhz0x2dfrc89c613jas8k3jyzlyahdyh-xdg-desktop-portal-1.8.1/libexec/xdg-desktop-portal
           │   │ │ ├─xdg-desktop-portal-gtk.service 
           │   │ │ │ └─4406 /nix/store/x6ijm9krygfx2in3d3cmhs5615gyk8sl-xdg-desktop-portal-gtk-1.8.0/libexec/xdg-desktop-portal-gtk
           │   │ │ ├─xdg-desktop-portal-wlr.service 
           │   │ │ │ └─4419 /nix/store/m4zqzrkl952dg1zvzia5lj3ypads0h3y-xdg-desktop-portal-wlr-0.4.0/libexec/xdg-desktop-portal-wlr
           │   │ │ └─dbus.service 
           │   │ │   └─3177 /nix/store/j9g07z990p9agrdh44j2wmddy7nd24gk-dbus-1.12.20/bin/dbus-daemon --session --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
           │   │ └─init.scope 
           │   │   ├─3158 /nix/store/3s1ygbkri8rc2z39cv53z55z4cqldpwq-systemd-247.6/lib/systemd/systemd --user
           │   │   └─3159 (sd-pam)
           │   └─session-1.scope 
           │     ├─ 2966 /nix/store/apzq0zhwqhgqvwlnczpdgfz0wy4cnm5n-shadow-4.8.1/bin/login --
           │     ├─ 3181 /nix/store/d6y2cqlcvdgx2jvsgd42bakma1cap97j-sway-unwrapped-1.6.1/bin/sway
           │     ├─ 3629 /nix/store/diwkkrrknlw0kh3554cvikzmqwhqca0h-swaybg-1.1/bin/swaybg -o DP-1 -i /home/mightyiam/.config/nixpkgs/sway/background-right.jpg -m fill -o DP-2 -i /home/mightyiam/.config/nixpkgs/sway/background-left.jpg -m fill
           │     ├─ 3633 /nix/store/vw27ix916yd37967r402k3bb4p6sqcwk-sway-1.6.1/bin/swaybar -b bar-0
           │     ├─ 3635 /home/mightyiam/.nix-profile/bin/mako
           │     ├─ 3657 /home/mightyiam/.nix-profile/bin/i3status-rs /home/mightyiam/.config/i3status-rust/config-bottom.toml
           │     ├─ 4306 Xwayland :0 -rootless -terminate -core -listenfd 29 -listenfd 31 -wm 72
           │     ├─ 4333 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/bin/.firefox-wrapped
           │     ├─ 4581 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 1 -isForBrowser -prefsLen 1 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4735 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 2 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4748 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 3 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4775 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 4 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4779 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 5 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4788 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 6 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4792 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 7 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 4810 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 8 -isForBrowser -prefsLen 167 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 5045 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -childID 9 -isForBrowser -prefsLen 5010 -prefMapSize 246605 -jsInit 285980 -parentBuildID 20210917024756 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 tab
           │     ├─ 5425 /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/firefox -contentproc -parentBuildID 20210917024756 -prefsLen 5721 -prefMapSize 246605 -appdir /nix/store/1dvg5y7rxy9xavja8v4ra13f6ya77hr3-firefox-92.0/lib/firefox/browser 4333 rdd
           │     ├─10289 alacritty
           │     ├─10312 tmux new-session
           │     ├─10333 tmux new-session
           │     ├─10378 -zsh
           │     ├─10765 systemctl status
           │     ├─10766 wl-copy
           │     └─10767 cat
           ├─init.scope 
           │ └─1 systemd
           └─system.slice 
             ├─systemd-udevd.service 
             │ └─1681 /nix/store/3s1ygbkri8rc2z39cv53z55z4cqldpwq-systemd-247.6/lib/systemd/systemd-udevd
             ├─docker.service 
             │ ├─3687 /nix/store/b3lbgyirb8hpbq3yka73qspg2gy6p507-moby-20.10.8/libexec/docker/dockerd --group=docker --host=fd:// --log-driver=journald --live-restore
             │ └─3771 containerd --config /var/run/docker/containerd/containerd.toml --log-level info
             ├─polkit.service 
             │ └─3204 /nix/store/wq3qmcir2llvnxn6cbpspibp9mqnfha5-polkit-0.119/lib/polkit-1/polkitd --no-debug
             ├─rtkit-daemon.service 
             │ └─3201 /nix/store/rnbya5658mr84jvcsj8q11fippgy9g15-rtkit-0.13/libexec/rtkit-daemon
             ├─systemd-journald.service 
             │ └─1648 /nix/store/3s1ygbkri8rc2z39cv53z55z4cqldpwq-systemd-247.6/lib/systemd/systemd-journald
             ├─NetworkManager.service 
             │ └─2336 /nix/store/xnprrp4izbkhi0lj5mxj8r5pbn68vn49-networkmanager-1.32.10/sbin/NetworkManager --no-daemon
             ├─nscd.service 
             │ └─2808 nscd
             ├─zfs-zed.service 
             │ └─2217 /nix/store/ns6rifm17r0lp17w8gb4qr5db4cwbkj9-zfs-user-2.1.1/sbin/zed -F
             ├─dbus.service 
             │ └─2205 /nix/store/j9g07z990p9agrdh44j2wmddy7nd24gk-dbus-1.12.20/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
             ├─systemd-timesyncd.service 
             │ └─2194 /nix/store/3s1ygbkri8rc2z39cv53z55z4cqldpwq-systemd-247.6/lib/systemd/systemd-timesyncd
             └─systemd-logind.service 
               └─2275 /nix/store/3s1ygbkri8rc2z39cv53z55z4cqldpwq-systemd-247.6/lib/systemd/systemd-logind

```

How does this even happen?
