From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Sun, 10 Apr 2022 05:25:10 +0000
Message-ID: <121636.c1094182546@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1094182546
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried copying clevis and some of its dependencies into the initrd using the undocumented `boot.initrd.extraUtilsCommands` option, which I was already using for `havegd`.

`copy_bin_and_libs` works as expected on `${pkgs.jose}/bin/jose`, `bash` and `curl`, but i'm not sure what to do about the bash scripts that clevis itself is composed of. If I use that function on the scripts, they are `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.1-p16/bin/bash` as an interpreter. I looked around I don't think the nixos stage 1 stuff has anything in place to support copying scripts, but I hope I just missed something.

Since the initrd has `/bin/` populated with things including `/bin/bash`, using the initrd ssh to try to run clevis I tried just symlinking directories for clevis, cat and bash just based on the errors i got from trying to run it. e.g.:

```sh
ln -s / /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.1-p16
```

By doing that was able to execute `/bin/bash /bin/clevis luks unlock -d /dev/disk/by-uuid/... -n nixos-root`, which successfully ran `cryptsetup open` on a device bound to a tang server on the local network. I did not try the `sss` backend yet, and this machine does not have a tpm, so I can't test that out (maybe under qemu?)

Unforuntately I was not able to convince the boot process to proceed after unlocking the device. In order to boot I must first run `cryptsetup close` and then run `cryptsetup-askpass` as I would normally, because `cryptsetup open` at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L189 fails with e.g. `Device nixos-root already exists.` and therefore never breaks out of the loop.

I suppose the next step would be to patch `do_open_passphrase` so that it can break out of the password loop if the device gets unlocked independently of itself? Perhaps the `wait_target` function could be used to check if `/dev/mapper/${dev.name}` already exists? I might have a go at doing that in the next few days when I find more time for this.

After that in order to find a cleaner way to get the programs executable on the initrd, taking a closer look at these seems like a good idea:

- https://github.com/latchset/clevis/blob/master/src/luks/systemd/dracut/clevis/module-setup.sh.in
- https://github.com/latchset/clevis/blob/master/src/initramfs-tools/hooks/clevis.in

I'm personally interested in tang & sss providers from clevis, for tpm2 unlocking I would speculate that systemd is the likely path forward based on some ongoing efforts https://github.com/NixOS/nixpkgs/issues/139433#issuecomment-986187161, #134577, https://github.com/NixOS/nixpkgs/projects/51
