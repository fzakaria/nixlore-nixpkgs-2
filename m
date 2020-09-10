From: "sareyko" <sareyko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Thu, 10 Sep 2020 12:51:30 +0000
Message-ID: <97433.c690263852@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-690263852
X-GitHub-Login: sareyko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that I had to use @TethysSvensson's command, and @sareyko's did not work for me. Not using flakes here

I just tried again and can confirm that it doesn't work for me either. I guess I misremembered. Logging in as root (using `su`) and using either of the following commands works for me, however:

    NIXOS_INSTALL_BOOTLOADER=1 nixos-rebuild switch

    nixos-rebuild switch --install-bootloader

I guess `sudo` is doing something to the environment which prevents `nixos-rebuild` from passing `NIXOS_INSTALL_BOOTLOADER` to `systemd-boot-builder.py`. Using `sudo -i` and using the above commands doesn't work either.
