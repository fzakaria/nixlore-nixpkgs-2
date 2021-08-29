From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sun, 29 Aug 2021 15:55:52 +0000
Message-ID: <95903.c907816043@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-907816043
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bphenriques I was having the same issue as you this week (somehow got an `x86_64-darwin` installation of nix and was unable to reinstall it as an `aarch64-darwin` installation) and came up with a simple fix.

In my flake, I use `specialArgs` to override `pkgs` to point to a special nixpkgs with `system` explicitly set to `aarch64-darwin` and with an overlay to install x86 packages which do net yet compile on aarch64. After switching to the flake with nix-darwin, all of my executables were switched to arm. You can take a look at my flake here: https://github.com/starcraft66/os-config/blob/7758b954ddaf09316d627584ff64e4d09867e0b7/flake.nix#L127
