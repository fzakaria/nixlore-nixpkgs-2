From: "wernerb" <wernerb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sun, 24 Apr 2022 20:15:45 +0000
Message-ID: <169693.c1107910929@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107910929
X-GitHub-Login: wernerb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also new to nixos. (These are fresh installs on 3 raspberry pi 4's using UEFI)

I pinned to that commit using:
```
nix-channel --add https://github.com/NixOS/nixpkgs/archive/77a189e066a839b1c8bb7cb8c125d434d15854ac.tar.gz nix
```
Using `nixos-rebuild --upgrade switch` and I saw it recompile systemd and other packages in staging.

I got the following at the end:
```
created 5953 symlinks in user environment
building '/nix/store/3k1y00zp40xqlh6753c2xb4c1g622qm3-dbus-1.drv'...
building '/nix/store/79szadkq3n6fclclnja2ah615157i0dn-unit-polkit.service.drv'...
building '/nix/store/irl328kadqbw84rckx0a2ck14c3yrmh8-unit-systemd-fsck-.service.drv'...
building '/nix/store/3mcg7pd1nqnpm1ccsizgjgdmdp7glgh2-unit-dbus.service.drv'...
building '/nix/store/r5k4zzgcgz4y4ijkgircsmzb3lsh10wy-unit-dbus.service.drv'...
building '/nix/store/f1qba9052jd36llsvch9r5lf8djsh1w4-system-units.drv'...
building '/nix/store/37mbk9xdxzmp91jmsy7xrhirpig7xmaq-user-units.drv'...
building '/nix/store/dkrplm2dkmx18bxfxlhr8qpak54kf3mm-etc.drv'...
building '/nix/store/v0j4vp759jc4jmfbw3kk14dmnjnk7a96-nixos-system-rpi2-22.05pre-git.drv'...
could not find any previously installed systemd-boot, installing.
Skipping "/boot/EFI/systemd/systemd-bootaa64.efi", since it's owned by another boot loader.
Skipping "/boot/EFI/BOOT/BOOTAA64.EFI", since it's owned by another boot loader.
Traceback (most recent call last):
  File "/nix/store/njqg3dr1df08613swf9ygr3zyiqsld3g-systemd-boot", line 316, in <module>
    main()
  File "/nix/store/njqg3dr1df08613swf9ygr3zyiqsld3g-systemd-boot", line 267, in main
    subprocess.check_call(["/nix/store/w0n6sz2b3jb123nhjqr46610ikskpxxn-systemd-250.4/bin/bootctl", "--path=/boot", "update"])
  File "/nix/store/9zncdsgdwz3h7hnmfqnc0ya0c27hwfi7-python3-3.9.12/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/w0n6sz2b3jb123nhjqr46610ikskpxxn-systemd-250.4/bin/bootctl', '--path=/boot', 'update']' returned non-zero exit status 1.
warning: error(s) occurred while switching to the new configuration
```
Running it as sudo locally:
```
[root@rpi2:/home/werner]# /nix/store/w0n6sz2b3jb123nhjqr46610ikskpxxn-systemd-250.4/bin/bootctl update
Skipping "/boot/EFI/systemd/systemd-bootaa64.efi", since it's owned by another boot loader.
Skipping "/boot/EFI/BOOT/BOOTAA64.EFI", since it's owned by another boot loader.
```
When i remove those two files then the update command does succeed.

Tagging @trofi
