From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4 USB boot support
Date: Fri, 07 May 2021 23:56:05 +0000
Message-ID: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Boots on Rpi4 via an SD card **(USB didn't boot)**. I do get an error for bluetooth: 
![IMG_20210507_215617](https://user-images.githubusercontent.com/126339/117502317-a04c6280-af7f-11eb-8e1d-b484eae1ba0b.jpg)
> 
> Since that's better than not booting, let's merge this.

_Originally posted by @domenkozar in https://github.com/NixOS/nixpkgs/issues/121720#issuecomment-834738468_

* * *

Let's track USB boot issues here.

First, please describe the steps you have tried exhaustively. It would be helpful if you could either provide the Nixpkgs revision used to build the image, or an Hydra link to the job for the image.

I have not yet taken the time to *fully* USB boot a Raspberry Pi 4 NixOS image. USB support in #121720 was tested when the *initial boot firmware* was present on an SD card. It was tested with the *iso image* and not the *SD image*.

> *Initial Boot Firmware* here means U-Boot.

### Known working

 - UEFI iso image when the *initial boot firmware* is provided through an SD card (verified by samueldr)

### Not known 

 - SD image burnt on a USB drive
     - As-Is
     - With updated firmware files (?)
     - 8GiB variant vs. 2, 4
     - Pi 400?

Is the EEPROM firmware important? (I believe it is.)

### Testing information

When testing, please describe, if possible:

 - The variant **and** board revision.
 - The **EEPROM firmware version** in use
 - The USB storage type / model
 - Whether Raspberry Pi OS worked under the conditions
 - Whether U-Boot starts
 - Whether the system image stays stuck in Stage-1 or goes to Stage-2

Note that it is possible that not all USB drives work with the Raspberry Pi. Testing the official Raspberry Pi OS should be done to verify the board *should* or *should not* be able to boot from the drive you're using.

* * *

(cc #63720)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122130
