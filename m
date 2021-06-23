From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: 465.31 -> 470.42.01
Date: Wed, 23 Jun 2021 22:24:22 +0000
Message-ID: <127812.c867199745@nixpkgs.nixlore.dev>
In-Reply-To: <127812@nixpkgs.nixlore.dev>
References: <127812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127812#issuecomment-867199745
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ronthecookie it is a pitfall with fixed-output derivations. Here my attempt at explaining it: The version string or the way, how the file was fetched (inputs) is not part of the output hash, it is only the contents of the fetched archive. If the file which matches the hash is in the store, it will be reused, regardless of if the url was updated, as long as the hash is left the same.
Here a ticket on that:  https://github.com/NixOS/nix/issues/969

You can set the hash to  empty string `""` to force downloading the correct file, then update the hash.

I have two more change requests:
1. Please remove the `settingsVersion` override, it defaults to the same version as the driver.
2. Please also update `persistencedSha256` as there should be a corresponding version available https://github.com/NVIDIA/nvidia-persistenced/releases/tag/470.42.01 you can test-build it with `nix-build -A linuxPackages.nvidia_x11_beta.persistenced`
