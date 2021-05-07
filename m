From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Fri, 07 May 2021 21:01:37 +0000
Message-ID: <121834.c834777145@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834777145
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have just booted `nixos-sd-image-21.05pre287596.ae1c8ede09b-aarch64-linux` on an 8GB rpi4, and it seems USB does indeed not work, with either the new kernel or ordinary variants. What is presently the expected behaviour there?

What does "USB" and "not work" mean here? Does it mean "booting the image from a USB drive" or does it mean "booting from an SD card and using a USB keyboard on the running system"?

"Booting from USB" is unknown to me. There are too many variables to account for since the EEPROM firmware (yes, another firmware layer) will change the behaviour at boot for USB.

"USB keyboard on an otherwise running system" I expect to work. I burned an image using an instersection of [this PR, master, #121450, #121720] to an SD card, booted it to the shell, and was able to use a USB keyboard. Though for this basic support, I don't think any of the previously mentioned PRs are required, but I have not tested it either.
