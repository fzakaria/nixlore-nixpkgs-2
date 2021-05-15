From: "joan2937" <joan2937@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Sat, 15 May 2021 07:56:42 +0000
Message-ID: <122993.c841618519@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-841618519
X-GitHub-Login: joan2937
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce They are pure Linux, they do not use any special features of any particular SBC.

pigpio is tailored to the Raspberry Pi, it will not work an any other SBC.  It uses Broadcom features to do things which are  not (without a GREAT deal of effort) possible on other SBCs.  It needs to identify the Pi model to decide things like how many cores and GPIO.  This identification step is often what goes wrong on other OSs running on the PI.  They are missing a needed hook.  It's never insurmountable but is not something the pigpio maintainers can generally help with as it is OS specific.  Our main goal is ensuring pigpio works on PiOS (Raspbian as was).

The motivation behind lgpio/rgpio was to provide general purpose GPIO libraries using the new /dev/gpiochip interface rather than the deprecated sysfs interface.  They should work on any Linux SBC out of the box.
