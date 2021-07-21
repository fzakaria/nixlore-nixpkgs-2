From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Wed, 21 Jul 2021 06:29:23 +0000
Message-ID: <130882.c883928440@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-883928440
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ignore the fact that it is dkms, we just build all kernel modules upfront. Also ignore their makefile since it hard code paths to linux: https://github.com/maaarghk/soundwire-dkms/blob/master/Makefile#L10

You can build this kernel module similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix and https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/dpdk-kmods/default.nix

And make it available in `linuxPackages`.
