From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chaining luks mounts with one passphrase followed by keyfile devices doesn't work out of the box
Date: Mon, 15 Aug 2022 11:51:24 +0000
Message-ID: <184869.c1214926629@nixpkgs.nixlore.dev>
In-Reply-To: <184869@nixpkgs.nixlore.dev>
References: <184869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184869#issuecomment-1214926629
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your bootloader is on an encrypted drive an alternative is to copy the keys into the initrd.
You just unlock the first disk manually with a passphrase and the others will come up automatically:
```nix
{

  # Add the key to unlock the other drives to the initrd
  # (assuming the key is secrets/boot.key, relative to configuration.nix)
  boot.initrd.secrets = "/boot.key" = toString ./secrets/boot.key;

  # Use the key to mount devices on boot
  boot.initrd.luks.devices.secondary-disk =
    { device  = "/dev/disk/by-uuid/<some-gpt-uuid>";
      keyFile = "/boot.key";
    };

}
```
