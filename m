From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Tue, 26 Jul 2022 12:16:02 +0000
Message-ID: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to remap some keys in NixOs (Menu key to the key producing `<>` as US keyboards lack this key present on french keyboards). However, nothing works. I even tried to test the test-script proposed [here](https://github.com/NixOS/nixpkgs/issues/127443) proposed by @rnhmjoj :
```
import nixos/tests/make-test-python.nix ({...} :

{
  name = "swapping-keyboard-keys";

  machine = { pkgs, ... }:
    {
      documentation.enable = false;
      users.users.root.password = "";
      services.udev.extraHwdb =
        ''
          evdev:name:AT Translated Set 2 keyboard:*
           KEYBOARD_KEY_2c=x  # z -> x
           KEYBOARD_KEY_2d=z  # x -> z
        '';
    };

  testScript =
    ''
      machine.start()
      machine.wait_for_unit("getty.target")
      machine.sleep(2)
      machine.send_chars("root\n")
      machine.sleep(2)
      machine.send_key("ret")
      machine.sleep(2)
      machine.send_chars("echo zx > /test\n")
      machine.wait_for_file("/test")
      machine.succeed("grep -q xz /test")
    '';
})
```
but this test fails (it succeeds if we replace the last `xz` with `zx`, meaning that the change was not taken into account).

### Steps To Reproduce
Steps to reproduce the behavior:*
1. Create the above file and run `nix-build` on it.

Otherwise, I tried directly on my own system many combinaison like:
```
   service.udev.extraHwdb = ''
     keyboard:usb:v*p*
     KEYBOARD_KEY_70065=102nd
   '';
  # Or
  service.udev.extraHwdb = ''
     evdev:input:b0003v045Ep00DB*
     KEYBOARD_KEY_70065=102nd
  '';
```
but none of them had any effect any effect.

Also, when I read the code:

https://github.com/NixOS/nixpkgs/blob/fb222e008681fce4608e94f2d1dfdf3d03a364c4/nixos/modules/services/hardware/udev.nix#L38

I see that a file is supposed to be created in `/etc/udev/hwdb.d/99-local.hwdb` but this file is not present in my case, but I'm not sure if this file is going to be merged into the bin file:
```
$ ls /etc/udev/
hwdb.bin  rules.d

```
Note that I may just have done something bad, I don't know, but I find it weird that even the above test fails while it was supposed to pass before.

### Expected behavior

I expect remapping to work.

### Notify maintainers

I don't see any maintainers, so I'll just ping random people that edited this file https://github.com/NixOS/nixpkgs/issues/127443 @rnhmjoj @flokli @shlevy @alyssais @dasJ sorry if you should not be ping

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
Note that I my system is running 1ffba9f2f68 and I did the test on the latest unstable

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(leo): `"home-manager, local-nixos-unstable, local-nixpkgs-unstable, nixgl, nixos-20-03-20.03, nixos-unstable, test"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182966
