From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 17:36:34 +0000
Message-ID: <135758.c906607746@nixpkgs.nixlore.dev>
In-Reply-To: <135758@nixpkgs.nixlore.dev>
References: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906607746
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting and debugging!

This seem to be backported in https://github.com/systemd/systemd-stable/pull/97 (6. April).

We have systemd 247.6 from 24. March (https://github.com/systemd/systemd-stable/releases/tag/v247.6).

https://github.com/NixOS/nixpkgs/blob/b819ebd7f707bf79856604506b46604e0a003d89/pkgs/os-specific/linux/systemd/default.nix#L116

We would have to update at least to systemd 247.7 from May.

https://github.com/systemd/systemd-stable/releases/tag/v247.7

the latest 247 is 247.9

https://github.com/systemd/systemd-stable/releases/tag/v247.9

so, could we update systemd to a later minor version or should we revert the breaking commit?

cc @andir @Mic92 @flokli
