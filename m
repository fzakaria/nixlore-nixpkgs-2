From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 11:21:39 +0000
Message-ID: <164943.rc834198382@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833221929@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833221929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834198382
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,379 @@
> [...]
> +      # we isolate for switch-root. Use a dummy package so that
> +      # generateUnits will generate drop-ins instead of unit files.
> +      packages = [(pkgs.runCommand "dummy" {} ''
> +        mkdir -p $out/etc/systemd/system
> +        touch $out/etc/systemd/system/systemd-{makefs,growfs}@.service
> +      '')];
> +      services."systemd-makefs@".unitConfig.IgnoreOnIsolate = true;
> +      services."systemd-growfs@".unitConfig.IgnoreOnIsolate = true;

I looked at the vm test logs:
```
machine # [  OK  ] Finished Cleanup udev Database.
machine # [  OK  ] Reached target Switch Root.
machine #          Starting Switch Root...
machine # [    1.881830] systemd-journald[73]: Received SIGTERM from PID 1 (systemd).
machine # 
machine # <<< NixOS Stage 2 >>>
machine # 
machine # [    1.967187] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
machine # [    1.970678] booting system configuration /nix/store/c2birzmvm77j79lh5njrz18z2nrjg50i-nixos-system-machine-22.05.git.82102fc37da
machine # running activation script...
machine # setting up /etc...
machine # starting systemd...
machine # [    4.579760] systemd[1]: Inserted module 'autofs4'
machine # [    4.603075] systemd[1]: systemd 249.7 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
```
It looks like `initrd-switch-root.service` fails. It'd run `systemctl --no-block switch-root /sysroot`, but we don't use /sysroot inside the initrd, but /mnt-root. We then for some reason still run stage 2, which does exec systemd, instead of using `systemctl switch-root` - which might explain the `IgnoreOnIsolate` hacks we need to add currently.
