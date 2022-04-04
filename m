From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Mon, 04 Apr 2022 18:21:20 +0000
Message-ID: <167204.c1087871097@nixpkgs.nixlore.dev>
In-Reply-To: <167204@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#issuecomment-1087871097
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewing the changes, I'm reminded about how some virtualization software boots through a host-controlled GRUB. This is why `boot.loader.grub.version = if cfg.hvm then 2 else 1;` was used in the `amazon-image.nix.

To rephrase this, AFAIUI some virtualization software will consume the grub (1) config, but the guest is not in control of the GRUB install.

An "AWS expert" advice may be needed here to better understand the issue.
