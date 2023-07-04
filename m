From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Tue, 04 Jul 2023 06:41:46 +0000
Message-ID: <241356.c1619604135@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1619604135
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any direct reference to this in your config, but probably one of the external flakes that you use, sets `boot.loader.grub.extraInstallCommands` and uses `rmdir` instead of `${lib.getBin coreutils}/bin/rmdir`? 

PS: With a recent enough nix, you can set `nix.nixPath = [ "nixpkgs=flake:nixpkgs" ]` to get a working `NIX_PATH` for the old tooling
