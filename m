From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Sun, 26 Mar 2023 15:27:37 +0000
Message-ID: <173948.c1484131427@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1484131427
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm suffering of this issue as well, has anyone been able to solve it? thanks


I'm not sure if I understand it well, but it seems that this line is called without considering `boot.loader.generic-extlinux-compatible.enable = true;`.

https://github.com/NixOS/nixpkgs/blob/c0eaef738291600525a2a53d9031376aa4183f5e/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L80

If my idea is correct, I could add a condition checking for it in a PR, could someone let me know? thanks!
