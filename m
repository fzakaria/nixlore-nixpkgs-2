From: "vagnum08" <vagnum08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 13:39:31 +0000
Message-ID: <100120.rc503303014@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502991456@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502991456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503303014
X-GitHub-Login: vagnum08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +    patchShebangs ./build-aux/meson/postinstall.py
> +  '';
> +
> +  # Polkit rules aren't installed and we need them to authorize users via polkit
> +  # we refer to this file in the corresponding nixos module
> +  postInstall = ''
> +    mkdir ${placeholder "out"}/share/polkit-1/rules/
> +    cp ../data/polkit/cpupower-gui.rules ${placeholder "out"}/share/polkit-1/rules

> Actually, I spoke too soon. After removing the manual copy to `/etc` I started getting a dbus error. Turns out the `pkla` is still necessary.

The `.pkla` is not necessary. I have a guess what might be going one.

1. We know that the rules file is correct and works as expected when install in `/etc/`.
2. The reason that it might not work when installed in `/usr/share/polkit-1/rules.d` is the permission of `rules.d` directory.

 I did a test in an Arch Linux install and the permissions of `/usr/share/polkit-1` were:
```
 sudo ls -la /usr/share/polkit-1
total 0
drwxr-xr-x 1 root root      28 Dec 13  2016 .
drwxr-xr-x 1 root root    9314 Oct 12 13:58 ..
drwxr-xr-x 1 root root    3978 Oct 12 14:00 actions
drwxr-x--- 1 root root     462 Oct 12 14:00 rules.d
```
I found a bug report from 2017, https://bugs.archlinux.org/task/54604.
> systemd (as of now, from [testing]) version 233-5 changes the group of /usr/share/polkit-1/rules.d/ to root:root, while the
directory should really be group polkitd:
> this change makes polkit to not be able to read /usr/share/polkit-1/rules.d/systemd-networkd.rules

Apparently, the change needed manual user intervention to reset the permissions.
I noticed that the packages (on Arch) that use polkit (including the systemd package) run `install -d -o root -g 102 -m 750 "$pkgdir/usr/share/polkit-1/rules.d"` during packaging. The flag `-g 102` sets the group to polkitd.

Knowing the above, I run the following commands, and now the rules file works as expected.

```bash
$ sudo chown :polkitd /usr/share/polkit-1/rules.d/
$ sudo ls -la /usr/share/polkit-1
total 0
drwxr-xr-x 1 root root      28 Dec 13  2016 .
drwxr-xr-x 1 root root    9314 Oct 12 13:58 ..
drwxr-xr-x 1 root root    3978 Oct 12 14:00 actions
drwxr-x--- 1 root polkitd  462 Oct 12 14:00 rules.d
```

PS. I will have meson set the correct permissions in the next release.
