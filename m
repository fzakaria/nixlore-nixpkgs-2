From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Tue, 02 Feb 2021 21:04:00 +0000
Message-ID: <109280.c771984818@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-771984818
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The image builder profile adds modules to the available kernel modules:

 * https://github.com/NixOS/nixpkgs/blob/c0974f3604980e548607ad2587d267b0a74bb932/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix#L22-L27

This profile is also used by the Raspberry Pi 4 sd image, which uses an alternate kernel and configuration. In turn, see #111683, this module is not present on that *specialized* configuration.

The solution should make it possible for users of the NixOS options to "maybe add modules" too. Just saying in case it wasn't the foregone and obvious conclusion :).
