From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:52:40 +0000
Message-ID: <135828.c918566803@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918566803
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Jesus fuck, Broadcom.

For once the problem actually comes from the tradition of assuming the kernel knows best about the hardware's own description. The firmware is doing the right thing: describing its own hardware.

The kernel's view about device trees should, in my opinion, always have been built as discrete overlays on top of the firmware-innate FDT, rather than wholesale overriding it.

It would also have made loading overlays *by the firmware* automagically work. E.g. those raspberry pi overlay boards with an on-board DTB overlay that the firmware loads.
