From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature: OnlyKey auto-settime config option
Date: Thu, 02 Sep 2021 07:50:12 +0000
Message-ID: <136444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136444
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Annoying is having to manually `onlykey-cli settime` my key to get TOTP initialized. As the [main docs](https://docs.crp.to/command-line.html) point to [this ruleset](https://raw.githubusercontent.com/trustcrypto/trustcrypto.github.io/master/49-onlykey.rules), the following could be uncommented to allow the ability to automatically set the time when the device is plugged in.

```
SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0660", GROUP:="onlykey", RUN+="$NIX_STORE/bin/onlykey-cli settime"
KERNEL=="ttyACM*", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0660", GROUP:="onlykey", RUN+="$NIX_STORE/bin/onlykey-cli settime"
```

What I would expect is something similar to

```nix
# configuration.nix
{
  # ...
  hardware.onlykey = {
    enable = true;
    autoSettime = true;
  };
}
```

and with this flag set, `onlykey-cli` will be added to the `systemPackages` and the above UDEV rules would then be added to `/etc/udev/rules.d/99-local.rules` just as the current config does in the [hardware file](https://github.com/NixOS/nixpkgs/blob/6816676a4573410c036500e399f409f57d2e184f/nixos/modules/hardware/onlykey/default.nix).

```nix
# hardware/onlykey/default.nix
{
  # ...
  config = mkIf config.hardware.onlykey.enable {
    services.udev.extraRules = builtins.readFile ./onlykey.udev;
  };
  # new flag check here!
}
```

I wish I was more familiar with this side of GNU/Linux + Nix. Perhaps @kalbasit might see this as something trivial to add and helpful?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136444
