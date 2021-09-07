From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option boot.loader.grub.memtest86.enable not taking effect for iso image builds
Date: Tue, 07 Sep 2021 08:12:58 +0000
Message-ID: <136891.c914090004@nixpkgs.nixlore.dev>
In-Reply-To: <136891@nixpkgs.nixlore.dev>
References: <136891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136891#issuecomment-914090004
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr
yes, that's also what they do in memtest.nix, as mentioned above:
https://github.com/NixOS/nixpkgs/blob/863e6e8820ac213ab1baf14d7cb408d599bd359f/nixos/modules/system/boot/loader/grub/memtest.nix#L25

`nixpkgs.config.allowUnfree = true;` is a must for passmark memtest to work there.

`nixpkgs.config.allowUnfree` could be well used as discriminator in iso-image.nix as well.
