From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 SD card image broken on master
Date: Fri, 07 May 2021 21:24:32 +0000
Message-ID: <111683.c834790367@nixpkgs.nixlore.dev>
In-Reply-To: <111683@nixpkgs.nixlore.dev>
References: <111683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-834790367
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it solved this issue.

#121834 *works around the issue* by removing the raspberry pi 4 board-specific image.

With #121720 merged, the modules are still added to the raspberry pi 4 board-specific image, even if they're not present in the kernel build. In fact, there may be *more* failures! It ends up adding more modules present in mainline, absent from the vendor-specific kernel build.
