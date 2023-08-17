From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 17 Aug 2023 06:10:00 +0000
Message-ID: <249364.c1681669979@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-1681669979
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the espanso service needs a wrapper. Wireshark does the following for its `dumpcap` capabilities:

https://github.com/NixOS/nixpkgs/blob/caac0eb6bdcad0b32cb2522e03e4002c8975c62e/nixos/modules/programs/wireshark.nix#L34-40

Instead of dumpcap, espanso needs `cap_dac_override`.

Maybe alternatively it might be better for systemd to set the capability. It seems https://www.freedesktop.org/software/systemd/man/systemd.exec.html#CapabilityBoundingSet= should be able to do so.
