From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/drbd: fix syntax for etc config file and systemd service
Date: Fri, 15 Jan 2021 03:14:14 +0000
Message-ID: <109406.c760617340@nixpkgs.nixlore.dev>
In-Reply-To: <109406@nixpkgs.nixlore.dev>
References: <109406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109406#issuecomment-760617340
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you use this module?

I just started trying to use it for an HA SAN.  There are some quirks to the pkg too.  Version 8 is not compatible with Linux kernel 5.x; I had to set `boot.kernelPackages = pkgs.linuxPackages_4_19`.  I tried to compile version 9 with nix, but it's going to take more work; the build stage looks for the kernel src directory, which isn't in the nix-store.

> I wonder how long this has been broken for...

It looks like the breaking change happened about one year ago: https://github.com/NixOS/nixpkgs/commit/1d61efb7f177f7b70c467ab4940fde0a3481d4dc#diff-168f1268fc04de9bceed6749379d94d8c5d45c3aeb9780ae3337851cbd6b603f
