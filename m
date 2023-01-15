From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hardware.i2c.enable` incorrectly uses systemd's "uaccess" udev tag
Date: Sun, 15 Jan 2023 09:08:14 +0000
Message-ID: <210856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210856
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The documentation for `hardware.i2c.enable` says that it grants access to i2c devices to "any user with a seat", but it doesn't. 

### Steps To Reproduce
1. Set `hardware.i2c.enable = true`
2. Plug in an i2c device while a user has a seat
3. Run `getfacl` on the i2c device and notice that the user has not been given access

### Additional context
The problem is that the option [is implemented] by adding a rule with `TAG+="uaccess"` to `services.udev.extraRules`. However, this use of the uaccess tag is ineffective, because rules in `services.udev.extraRules` get written to `99-local.rules`, and according to [this comment] in systemd/systemd#4288, the uaccess tag should be set *before* `73-seat-late.rules` where it is used.

[is implemented]: https://github.com/NixOS/nixpkgs/blob/befc83905c965adfd33e5cae49acb0351f6e0404/nixos/modules/hardware/i2c.nix#L34
[this comment]: https://github.com/systemd/systemd/issues/4288#issuecomment-348166161

I have confirmed that as a workaround, the following configuration can be used instead of, or in addition to, setting `hardware.i2c.enable`:
```nix
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "i2c-udev-rules";
      text = ''ACTION=="add", KERNEL=="i2c-[0-9]*", TAG+="uaccess"'';
      destination = "/etc/udev/rules.d/70-i2c.rules";
    })
  ];
```

I almost want to just submit a pull request to use exactly that instead of the current implementation (except not changing the original rule text, i.e. keeping its references to `cfg.groups`). However, I'm not sure if this is the appropriate method for adding this udev rule. I checked other parts of nixpkgs and in a lot of cases it seems like `mkDerivation` is being used for some reason.

### Notify maintainers
@rnhmjoj (who also implemented the option originally in #111996 to fix #91771)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210856
