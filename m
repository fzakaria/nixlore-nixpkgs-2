From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: Make every option optional
Date: Thu, 31 Dec 2020 05:02:26 +0000
Message-ID: <107676.c752844528@nixpkgs.nixlore.dev>
In-Reply-To: <107676@nixpkgs.nixlore.dev>
References: <107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107676#issuecomment-752844528
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I applied the changes (using `sudo nixos-rebuild -I nixpkgs=$NIXPKGS_LOCAL switch`), and made the following changes in my `/etc/nixos/configuration.nix`:

```nix
{
  services = {
    xserver = {
      enable = true;
      libinput.enable = true;
      inputClassSections = [
        ''
          Identifier "mouse"
          MatchIsPointer "on"
          Option "AccelProfile" "flat"
        ''
        ''
          Identifier "touchpad"
          MatchIsTouchpad "on"
          Option "NaturalScrolling" "on"
          Option "Tapping" "on"
          Option "TappingButtonMap" "lmr"
        ''
      ];
    };
  };
}
```

This seems to work, I have natural scrolling enabled in my touchpad but not in my mouse. Just to make sure that all devices are running with `libinput` and not `evdev`, I did a `cat /var/log/X.0.log | grep libinput` and this is the result:

```
[  2846.661] (II) Using input driver 'libinput' for 'Power Button'
[  2846.693] (II) Using input driver 'libinput' for 'Video Bus'
[  2846.715] (II) Using input driver 'libinput' for 'Video Bus'
[  2846.735] (II) Using input driver 'libinput' for 'Power Button'
[  2846.754] (II) Using input driver 'libinput' for 'Sleep Button'
[  2846.775] (II) Using input driver 'libinput' for 'Integrated_Webcam_HD: Integrate'
[  2846.803] (II) Using input driver 'libinput' for 'DLL07BF:01 06CB:7A13 Mouse'
[  2846.834] (II) Using input driver 'libinput' for 'DLL07BF:01 06CB:7A13 Touchpad'
[  2846.871] (II) Using input driver 'libinput' for 'Corsair Raptor HS40'
[  2846.905] (II) Using input driver 'libinput' for 'Logitech MX518 Gaming Mouse'
[  2847.047] (II) Using input driver 'libinput' for 'Logitech MX518 Gaming Mouse Keyboard'
[  2847.076] (II) Using input driver 'libinput' for 'Logitech MX518 Gaming Mouse Consumer Control'
[  2847.101] (II) Using input driver 'libinput' for 'Logitech MX518 Gaming Mouse System Control'
[  2847.123] (II) Using input driver 'libinput' for 'Logitech Gaming Keyboard G610'
[  2847.151] (II) Using input driver 'libinput' for 'Logitech Gaming Keyboard G610 Keyboard'
[  2847.172] (II) Using input driver 'libinput' for 'Logitech Gaming Keyboard G610 Consumer Control'
[  2847.203] (II) Using input driver 'libinput' for 'Intel HID events'
[  2847.217] (II) Using input driver 'libinput' for 'Intel HID 5 button array'
[  2847.230] (II) Using input driver 'libinput' for 'Dell WMI hotkeys'
[  2847.254] (II) Using input driver 'libinput' for 'AT Translated Set 2 keyboard'
[  2847.270] (II) Using input driver 'libinput' for 'PS/2 Synaptics TouchPad'
[  2847.325] (II) Using input driver 'libinput' for 'Logitech MX518 Gaming Mouse Consumer Control'
```
