From: "reirob" <reirob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.video.hidpi.enable = true breaks nixos-rebuild
Date: Wed, 04 Nov 2020 15:27:19 +0000
Message-ID: <102773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102773
X-GitHub-Login: reirob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When adding

```nix
hardware.video.hidpi.enable = true;
```

To my NixOS configuration I get when launching `sudo nixos-rebuild switch --upgrade --show-trace`:

```
# many lines ending with:
/nix/store/ba4p71msbb4bvcjc8isxn9w7d5m21qpb-extra-utils/bin/fsck.btrfs' -> 'btrfsck'
'/nix/store/rj6a0zv814zsknnx9ankrqhbzgfh27i3-cryptsetup-2.3.3/bin/cryptsetup' -> '/nix/store/ba4p71msbb4bvcjc8isxn9w7d5m21qpb-extra-utils/bin/cryptsetup'
'/nix/store/mqimkd6mgx78ng3cpwzqpqi2kic0jf7m-cryptsetup-askpass/bin/cryptsetup-askpass' -> '/nix/store/ba4p71msbb4bvcjc8isxn9w7d5m21qpb-extra-utils/bin/cryptsetup-askpass'
cp: missing destination file operand after '/nix/store/ba4p71msbb4bvcjc8isxn9w7d5m21qpb-extra-utils/share/consolefonts/font.psf'
Try 'cp --help' for more information.
builder for '/nix/store/sri3bv1h184z0pqww63vranlbzq67p7j-extra-utils.drv' failed with exit code 1
cannot build derivation '/nix/store/wvj2qfimsdsn94ricbca8nhlgskp359a-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0s224kkm1f3kgzc9gvc3l3l4is5b0b2c-initrd-linux-5.4.73.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5y2mwl4zzqzw3xv64z99ccyym02synp-nixos-system-thinkpad-x1e-20.09.1599.d105075a1fd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y5y2mwl4zzqzw3xv64z99ccyym02synp-nixos-system-thinkpad-x1e-20.09.1599.d105075a1fd.drv' failed
```


**Expected behavior**
I expect the console font to become bigger and readable, on boot up and before I need to enter my Disk-Encryption password.
I have a high resolution and with my eyes it is very difficult to read the console font.

**Metadata**

```
#> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1599.d105075a1fd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1599.d105075a1fd, nixos-hardware"`
 - channels(reirob): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102773
