From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 26 Nov 2024 13:03:16 +0000
Message-ID: <156754.c2500749323@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-2500749323
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code is messy enough that I don't really feel too much like digging into it, but at first glance it looks like the added conditional confuses the nix parser and lets it return the last string instead of the pkg.runCommand call. You can verify by i.e. adding a lib.traceVal around efiDir or brackets around the efiDir declaration.

The later fixes the build, but I am fine with reverting and think it's reasonable to expect people to at least build an uncustomized isoImage before merging to that module.
