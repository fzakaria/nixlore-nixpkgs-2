From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Fri, 29 Apr 2022 05:27:06 +0000
Message-ID: <97305.c1112888715@nixpkgs.nixlore.dev>
In-Reply-To: <97305@nixpkgs.nixlore.dev>
References: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305#issuecomment-1112888715
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this happened to me on my workstation. It may also have been more like https://github.com/NixOS/nixpkgs/issues/61755 or something completely different, can't tell. But what happened is that I rebuilt my local system multiple times with `nixos-rebuild switch` and after that I couldn't reboot my system anymore. I was playing with `services.xss-lock` and `home-managers` `screen-locker` modules so that definitively shouldn't have any effect.

Initially I had an error saying something like `mv: /bin/sh is already the same as bin/.sh.tmp`. But in reality `/bin/sh` was a broken symlink pointing to nothing ( `-> ''`) while `/bin/.sh.tmp` was a proper symlink into the nix store. When I removed `/bin/sh` it told me that the same was the case for `/usr/bin/env` and `/usr/bin/.env.tmp`. After removing `(usr/bin/env` too, I got above error. Removing `uid-map`, `gid-map` and lateron also `auto-subuid-map` seems to solve the problem as the machine regenerated the files properly (I actually renamed the whole `/etc/ -> /etc.old` and `/var -> /var.old`  and ran `nixos-install` from a live ISO). Weirdly the `home-manager` service for my user failed with following error for a lot of files:
```
Apr 28 22:05:10 afonil hm-activate-samuelh[1443]: cmp: /home/samuelh/.config/dunst/dunstrc: Is a directory
Apr 28 22:05:10 afonil hm-activate-samuelh[1430]: Existing file '/home/samuelh/.config/dunst/dunstrc' is in the way of '/nix/store/6dszxk7vkdwayk2msir9rgycglwfhyq2-home-manager-files/.config/dunst/dunstrc'
Apr 28 22:05:10 afonil hm-activate-samuelh[1445]: cmp: /home/samuelh/.config/environment.d/10-home-manager.conf: Is a directory
Apr 28 22:05:10 afonil hm-activate-samuelh[1430]: Existing file '/home/samuelh/.config/environment.d/10-home-manager.conf' is in the way of '/nix/store/6dszxk7vkdwayk2msir9rgycglwfhyq2-home-manager-files/.config/environment.d/10-home-manager.conf'
Apr 28 22:05:10 afonil hm-activate-samuelh[1447]: cmp: /home/samuelh/.config/git/config: Is a directory
Apr 28 22:05:10 afonil hm-activate-samuelh[1430]: Existing file '/home/samuelh/.config/git/config' is in the way of '/nix/store/6dszxk7vkdwayk2msir9rgycglwfhyq2-home-manager-files/.config/git/config'
```

I solved this with the following magic. It takes the files from the journal and moves them to the folder `bad`. After that I could restart the service just fine:
```
mkdir bad
mv -t bad/ $(journalctl -u home-manager-samuelh.service | grep 'Existing file' | awk '{ print $8 }' | tr -d "'")
```

The files in the folder `bad` are equally corrupted as the `/bin/sh` and `/usr/bin/en` files were:
```
[samuelh@afonil:~]$ ls -lah bad/
total 4.0K
drwxr-xr-x 1 samuelh users 1.1K Apr 28 22:25 .
drwx------ 1 samuelh users  872 Apr 29 06:51 ..
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 10-home-manager.conf -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 {446900e4-71c2-419f-a6a7-df9c091e268b}.xpi -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 87677a2c52b84ad3a151a4a72f5bd3c4@jetpack.xpi -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 blueman-applet.service -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 config -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 config.nix -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 {d7742d87-e61d-4b78-b8a1-b469842139fa}.xpi -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 dunstrc -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 dunst.service -> ''
lrwxrwxrwx 1 samuelh users    0 Apr 28 12:51 flameshot.service -> ''
```

I assume this is some error during activation, maybe even a problem with `btrfs`?

It might make sense to have some kind of check in the activation which makes sure that such broken symlinks and broken/unreadable `/var/lib/nixos/uid-map`files are properly removed/recreated (Or are the `*-map` files usually never recreated?). Of course fixing the reason this behaviour happens is even better but I can imagine that there is always some edge case where e.g. a cold reset of a system which is activating can cause such broken symlinks which don't get overwritten properly.
