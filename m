From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 07:02:56 +0000
Message-ID: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

My services.udev.extraHwdb rules for swapping keyboard keys worked on NixOS 20.09 but no longer work on 21.05.

**To Reproduce**

I have the following in my `configuration.nix`:

```nix
    # keyboard swaps
    services.udev.extraHwdb = ''
      evdev:input:b*v04F2p0833*  # USB keyboard: AmazonBasics wired ("CHICONY USB Keyboard")
      evdev:input:b*v045Ep07A5*  # USB keyboard: Microsoft Ergonomics Sculpt wireless ("Microsoft Microsoft® 2.4GHz Transceiver v9.0")
       KEYBOARD_KEY_70029=capslock  # map esc to caps lock
       KEYBOARD_KEY_70039=esc       # map caps lock to esc
       KEYBOARD_KEY_700e6=rightctrl # map right alt to right ctrl
       KEYBOARD_KEY_700e4=rightalt  # map right ctrl to right alt
    '';
```

This works fine on NixOS 20.09, i.e. I observe that the esc and caps lock keys are swapped and the right alt and right ctrl keys are swapped. But on NixOS 21.05, the rules don't seem to be doing anything.

I inspected the /etc/udev/hwdb.bin files from a 20.09 system profile and a 21.05 system profile on my machine in a hex editor. I'm not sure what the data format of those files is, but I can see that last few bytes of both files seem to contain text from my `services.udev.extraHwdb` setting. Before:

```
008b4930: 7030 0034 6570 3132 3231 3a2a 006e 7075  p0.4ep1221:*.npu
008b4940: 743a 6200 7630 3446 3270 3038 3333 2a00  t:b.v04F2p0833*.
008b4950: 204b 4559 424f 4152 445f 4b45 595f 3730   KEYBOARD_KEY_70
008b4960: 3032 3900 7630 3400 4570 3037 4135 2a00  029.v04.Ep07A5*.
008b4970: 204b 4559 424f 4152 445f 4b45 595f 3730   KEYBOARD_KEY_70
008b4980: 3033 3900 204b 4559 424f 4152 445f 4b45  039. KEYBOARD_KE
008b4990: 595f 3730 3065 3600 7269 6768 7463 7472  Y_700e6.rightctr
008b49a0: 6c00 204b 4559 424f 4152 445f 4b45 595f  l. KEYBOARD_KEY_
008b49b0: 3730 3065 3400 7269 6768 7461 6c74 00    700e4.rightalt.
```

After:

```
008d2440: 0034 6570 3132 3231 3a2a 0061 2a00 6e70  .4ep1221:*.a*.np
008d2450: 7574 3a62 0076 3034 4632 7030 3833 332a  ut:b.v04F2p0833*
008d2460: 0020 4b45 5942 4f41 5244 5f4b 4559 5f37  . KEYBOARD_KEY_7
008d2470: 3030 3239 0076 3034 0045 7030 3741 352a  0029.v04.Ep07A5*
008d2480: 0020 4b45 5942 4f41 5244 5f4b 4559 5f37  . KEYBOARD_KEY_7
008d2490: 3030 3339 0020 4b45 5942 4f41 5244 5f4b  0039. KEYBOARD_K
008d24a0: 4559 5f37 3030 6536 0072 6967 6874 6374  EY_700e6.rightct
008d24b0: 726c 0020 4b45 5942 4f41 5244 5f4b 4559  rl. KEYBOARD_KEY
008d24c0: 5f37 3030 6534 0072 6967 6874 616c 7400  _700e4.rightalt.
```

So presumably whatever changed to cause the breakage was on the reading end of `hwdb.bin` rather than the writing end. Not sure how to investigate any further.

(BTW, I see that `udevadm hwdb` has been deprecated in favor of `systemd-hwdb`, so maybe we should change the command that generates the `hwdb.bin` file regardless - but that's a separate matter.)

**Expected behavior**

I expected the esc and caps lock keys to be swapped and the right alt and right ctrl keys to be swapped on my Microsoft Ergonomics Sculpt wireless keyboard after booting into a system with the described value of the `services.udev.extraHwdb` NixOS option.

**Notify maintainers**
There don't seem to be any maintainers of the udev module, so I guess I'll just ping the last few people from the git history of the module who seem to have made possibly relevant changes to the module: @rnhmjoj @flokli @shlevy. Sorry if you weren't the right people to ping.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.1076.bad3ccd099e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-20.09.4321.115dbbe82eb"`
 - channels(fs): `"nixpkgs-21.11pre293448.2a1c29ef4ba"`
 - nixpkgs: `/home/fs/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127443
