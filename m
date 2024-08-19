From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Mon, 19 Aug 2024 13:49:36 +0000
Message-ID: <260670.c2296628949@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-2296628949
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you enabling `security.nesting=true` on your container? I would guess not, which is why LoadCredential is being overwritten.

In general, it's strongly recommended to use nested containers with NixOS. While the OS technically works without it, I think nesting is required even for simple nix builds.

The configuration in /run only gets created if not nested https://github.com/lxc/distrobuilder/blob/f03da024aa1b45624214e8020eccd1b9dda9cf43/distrobuilder/lxc.generator#L177-L182

And is verified in our tests https://github.com/NixOS/nixpkgs/blob/097350409e37e6fd7d6f93610107fa15f6d82911/nixos/tests/incus/container.nix#L109

Note that we patch that upstream generator here https://github.com/NixOS/nixpkgs/blob/af52c7b5155c9b0f68690ecddfcd8957c8214495/pkgs/tools/virtualization/distrobuilder/nixos-generator.patch
