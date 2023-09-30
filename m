From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 254 breaks boot.initrd.systemd.enable
Date: Sat, 30 Sep 2023 11:04:41 +0000
Message-ID: <258180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258180
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since updating

```
systemd: 253.6 → 254.3, +1099.5 KiB
```

I had to remove `boot.initrd.systemd.enable` because it would break in some weird ways. I am using impermanence with a tmpfs, LUKS and btrfs subvolumes for `/nix` and `/home`.

One of the symptoms of the issue is that `/sysroot` stays around and has `var/lib` and `var/log` with contents in it.

`bluetoothd` also cannot find my paired devices anymore when using systemd in the initrd. So what I think is happening is that it's already running before pivoting to the real `/` and has some files open in `/sysroot` so that also cannot be unmounted or removed?

Another small change that I have noticed and maybe has something to do with this is that /mnt is no longer created automatically anymore. This is true for either initrds.

After disabling systemd in the initrd, things are looking pretty normal again for now.

Please let me know if there is anything else that I can test or if any info is missing. :)

### Notify maintainers

@RaitoBezarius 

@flokli 
@Kloenk 
@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230927.8a86b98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258180
