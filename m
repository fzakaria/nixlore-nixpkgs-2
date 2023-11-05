From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 12:06:13 +0000
Message-ID: <146636.c1793718026@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793718026
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well. I did just that and rebooted. I confirmed that the usermode otd service did not exist anymore. The system and osu do detect my tablet and I can use it to input into osu. I can however not adjust the rotation, and osu still has troubles opening the tablet device files.
> 
> ![image](https://user-images.githubusercontent.com/28912031/280524817-5a8a0648-96a8-42d8-858c-559dc3497c9c.png)

Probably missing the udev files:

https://github.com/NixOS/nixpkgs/blob/85f1ba3e51676fa8cc604a3d863d729026a6b8eb/nixos/modules/hardware/opentabletdriver.nix#L53-L55

You can either do the same as above and add the `opentabletdriver` to `services.udev.packages` (this will only add the udev rules), or manually add the udev rules for your tablet.
