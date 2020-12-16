From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 10:22:07 +0000
Message-ID: <105777.c746044961@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-746044961
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have an initrd/kernel that's big enough to make a difference there, you've got another problem :) zstd is already about five times faster than gzip which was the default so far.

As indicated by Atemu https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-743760608, the initrd filesize matters more, since we don't want to fill up the boot partition. You're always free to change the `boot.initrd.compression` setting for your own setup, but I think `zstd` is a more balanced option for the distribution default.
