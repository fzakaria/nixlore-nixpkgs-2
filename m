From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Mon, 03 Jan 2022 20:57:09 +0000
Message-ID: <104609.c1004353504@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-1004353504
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this issue since it's stale, but mainly because the variables are now different enough (Raspberry Pi boot firmwares, U-Boot, default Linux kernel) that anyone *newly* facing this issue is more than likely facing a different issue. Furthermore, there may be confusion in this thread with suggestions about updating the EEPROM firmware on a board which does not have one.

But I'm closing with these first things you (yes you) should know and consider if you are facing this issue:

  - `Starting Kernel ... ` means that U-Boot has handed off control to the Linux kernel. The reason it's "stuck" there could be that it is not using the HDMI output for any reasons, assuming HDMI, or logging the output to a different place (e.g. to the display instead of to serial, or vice versa).
 - Try different HDMI cables, try different monitors. Different hardware seems to have caused different issues for different situations in the past.

And finally, if you can't seem to get it working, I invite you to open an issue, refer to this issue (or any other closed issue you might think are relevant), and importantly:

 - Tell us **exactly** which Raspberry Pi model you are using.
 - Tell us if you are using a fresh SD image, or an older build with updated generations.
 - When running a `nixos-rebuild't system, please share the configuration used.

* * *

@pinage404 this does not apply to you. Feel free to re-open this specific issue and discuss the specific situation you're now in.
