From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 21:16:24 +0000
Message-ID: <135828.c928288359@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928288359
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still trying to figure out if ft_board_setup is called in the generic boot process, but honestly it might be easier to just look at the log once I get the board hooked up to a display again.

Oh, looked again at the code and it *might* be called; `image_setup_libfdt` uses it, which is used in `bootm` in `boot_setup_fdt`. Looks likely it's used in the end.
