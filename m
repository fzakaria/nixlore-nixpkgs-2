From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 19:54:47 +0000
Message-ID: <135828.c928220414@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928220414
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TianoCore was actually a good pointer: https://github.com/tianocore/edk2-platforms/commit/bad0b9134b0e4a4e60d083c3d697d5ad99c2a7e9#diff-a4c80030ebbe12ded482507369d24076dbca1e8c3a42d0422f63958f2c93f86f

So at least they weren't checking the SoC revision before this change, and it looks like there are no more conditional changes after that. 

Assuming the Pi Foundation officially supports this, it looks like a uboot level hack should be enough here?
