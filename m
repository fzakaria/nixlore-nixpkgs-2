From: "bbqsrc" <bbqsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sat, 08 May 2021 13:34:39 +0000
Message-ID: <122130.c835366700@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835366700
X-GitHub-Login: bbqsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Variant and board revision: Raspberry Pi 4 Model B Rev 1.1 (2GB)
- EEPROM firmware version: tested with "Sep 3 2020" and "Feb 16 2021" (the eeprom in their 'latest' channel)
- USB storage type/model: [Kingston DataTraveler SE9 G2 (64GB)](https://www.kingston.com/datasheets/dtse9g2_en.pdf), some old Lexar 8GB USB 2.0, some old Verbatim "Store N Go" 8GB USB 2.0.

I used the `nixos-sd-image-21.05pre287596.ae1c8ede09b-aarch64-linux.img` image for all tests.

Started at eeprom version "Sep 3 2020", booted the Raspberry Pi OS from sd card to confirm everything was working and it was. Put the same image on USB, tried to boot from that. It would get reasonably far but then complain of EXT4 errors, which was strange. Reset the image and tried again, same behaviour.

Updated to "Feb 16 2021" via the sdcard raspbian, reset the image on the USB stick again, it booted cleanly this time. So can confirm USB boot works with their distro **but did require updating the eeprom for loading that USB stick**.

Attempted to boot with `nixos-sd-image-21.05pre287596.ae1c8ede09b-aarch64-linux.img` from sd card, which works, albeit with the same Bluetooth errors as listed in the bug description. Attempting to boot with the USB stick however results in being stuck at the loading kernel screen forever:

![photo_2021-05-08_15-31-41](https://user-images.githubusercontent.com/279099/117541149-cec74d80-b012-11eb-9041-e4a1aaa41ddf.jpg)

This occurs to all three USB sticks with no difference other than the printed current device information.

---

- Variant and board revision: Raspberry Pi 4 Model B Rev 1.4 (8GB)
- EEPROM firmware version: tested with "Sep 3 2020"

Using any of the USB sticks as before has the exact same "Starting kernel ..." stopping position.


Via sd card, it will boot all the way to bash, and show the bluetooth errors same as the 2GB model, but also USB doesn't work at all (as reported in another issue).

I haven't changed the eeprom version on this one yet because I don't want to interfere with testing of the USB fixes yet, but tested this 8GB model just for differential comparison.
