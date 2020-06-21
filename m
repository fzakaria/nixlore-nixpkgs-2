From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sun, 21 Jun 2020 09:31:26 +0000
Message-ID: <91195.c647103750@nixpkgs.nixlore.dev>
In-Reply-To: <91195@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#issuecomment-647103750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized this currently only fixes half of the problem - while one would now be able to pass this to the exlinux builder, the `generic-extlinux-compatible` is in charge of invoking the builder on the next configuration switch - and it doesn't know about the custom fdt specified, so it'd remove that option again, which is most likely not what we want.

I added the necessary option as `hardware.deviceTree.name`, use it from the `generic-extlinux-compatible` module, and expose the builder command generated there as a read-only NixOS option, which is now used by the `sd-image-*.nix` files - allowing us to get rid of all the additional imports there, too.
