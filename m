From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Mon, 11 Apr 2022 02:59:20 +0000
Message-ID: <121636.c1094492357@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1094492357
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more or less working config:

```nix
boot.initrd.extraUtilsCommands = ''
    # clevis dependencies
    copy_bin_and_libs ${pkgs.curl}/bin/curl
    copy_bin_and_libs ${pkgs.bash}/bin/bash
    copy_bin_and_libs ${pkgs.jose}/bin/jose

    # clevis scripts and binaries
    for i in ${pkgs.clevis}/bin/* ${pkgs.clevis}/bin/.clevis-wrapped; do
      copy_bin_and_libs "$i"
    done
'';
```

```nix
boot.initrd.luks.devices.nixos-root = {
  device = "/dev/disk/by-uuid/${uuid}";
  preOpenCommands = ''
    # what would be a sensible way of automating this? at the very least the versions should not be hard coded
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.1-p16
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-clevis-18
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-coreutils-9.0

    # this runs in the background so that /crypt-ramfs/device gets set up, which implies crypt-askpass
    # is ready to receive an input which it will write to /crypt-ramfs/passphrase.
    # for some reason writing that file directly does not seem to work, which is why the pipe is used.
    # the clevis_luks_unlock_device function is equivalent to the clevis-luks-pass command but avoid
    # needing to pass the slot argument.
    # using clevis-luks-unlock directly can successfully open the luks device but requires the name
    # argument to be passed and will not be detected by the stage-1 luks root stuff.
    bash -e -c 'while [ ! -f /crypt-ramfs/device ]; do sleep 1; done; . /bin/clevis-luks-common-functions; clevis_luks_unlock_device "$(cat /crypt-ramfs/device)" | cryptsetup-askpass' &
  '';
};
```

I'm running tang on another computer like this for testing with the keys set up in `/var/db/tang`, set up manually but based on the provided systemd unit files:

```sh
socat TCP4-LISTEN:8081 SYSTEM:"/nix/store/p4rs5d2w6y5zp4ax4ib2w82xgif73dss-tang-7/libexec/tangd /var/cache/tang";
```

To bind a keyslot, run this while tang is running:

```sh
clevis luks bind -d $DEV tang '{"url":"http://10.0.0.1:8081"}'
```
