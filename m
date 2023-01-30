From: "m5x" <m5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to configure kernel module load priority to prioritize driver from dddvb package
Date: Mon, 30 Jan 2023 23:02:07 +0000
Message-ID: <213658.c1409489656@nixpkgs.nixlore.dev>
In-Reply-To: <213658@nixpkgs.nixlore.dev>
References: <213658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213658#issuecomment-1409489656
X-GitHub-Login: m5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, big thanks for the package. For me its the only way to go because the version of the module distributed with the kernel does not support the card I have yet.

Nix runs `depmod` [here](https://github.com/NixOS/nixpkgs/blob/2caf4ef5005ecc68141ecb4aac271079f7371c44/pkgs/os-specific/linux/kmod/aggregator.nix#L32) and it uses `$out/etc/depmod.d` as the configuration directory. I have no experience with packaging yet so this might be quite naive but maybe the `dddvb` package could add a file to this directory containing the override?

It would be the ideal solution because that way the driver from the `dddvb` package would get automatically prioritized just by including it in the configuration.
