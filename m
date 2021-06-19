From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 14:10:58 +0000
Message-ID: <127443.c864411548@nixpkgs.nixlore.dev>
In-Reply-To: <127443@nixpkgs.nixlore.dev>
References: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443#issuecomment-864411548
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just tried on 20.09, 21.05 and master and it worked every time.
This is what I used to test your setup:

```nix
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

My guess would be the identifier of you keyboard has changed in between
kernel/udev updates. I don't what method you used to get those ids
(`v04F2p0833`, etc), but I checked the name of the device with
```
grep Name= /proc/bus/input/devices
```
and then used something like
```
evdev:name:AT Translated Set 2 keyboard:*
```
so, maybe try this, instead.
