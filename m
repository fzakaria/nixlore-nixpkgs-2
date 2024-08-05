From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Mon, 05 Aug 2024 10:18:52 +0000
Message-ID: <253260.c2268719252@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#issuecomment-2268719252
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand the talks about compile-time options and strain on hydra.

The `reboot-for-bitlocker` is not gated by a compile-time flag in systemd, it's already available today (if you manually edit `loader.conf`). It's also documented in the `loader.conf` manpage, for that matter.

This PR simply exposes a NixOS module system option to make that string appear, it's not causing any rebuilds (which is why it initially targeted master). As the option stays dormant if not set, tthis could also be backported to 23.05.

I rebased this PR to match the changes that happened in these files in the meantime. PTAL.
