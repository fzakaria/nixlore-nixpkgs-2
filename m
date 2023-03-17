From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dduper (fast deduplication for btrfs // 22.11 channel)
Date: Fri, 17 Mar 2023 07:52:46 +0000
Message-ID: <220681.c1473316133@nixpkgs.nixlore.dev>
In-Reply-To: <220681@nixpkgs.nixlore.dev>
References: <220681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220681#issuecomment-1473316133
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this specific hash format is nix-specific -- it's not just of the file, and most unimportant info about the patch is discarded before hashing (like the date it was created). Also there's no message about mismatched hashes, which there would be if the hash indeed did not match (Nix **ABSOLUTELY DOESN'T** mess around with hashes, that's what makes it so good!)

You'll have to wait a bit until my back port is released on the official Hydra channel (what you're using). In the mean time you can make a direct-from-Git build using [Flakes](https://nixos.wiki/wiki/Flakes)
