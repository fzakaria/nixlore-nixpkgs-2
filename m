From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Tue, 30 Mar 2021 08:54:44 +0000
Message-ID: <118018.r624008089@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#pullrequestreview-624008089
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a great idea; thank you @considerate.

To reduce the amount of garbage in the Nix store, it would be better to implement this as a single derivation that processes a list of images. I know this derivation is prettier and can be used for the same goal, but the performance difference is rather significant because of the size.

Further improvement is possible if you back this function by a function `streamMergedImage`, similar to `streamLayeredImage`, but I don't think we need to require that. (Perhaps it would be considerate ;)  )

What we do need is a test for this function. You can add it to `nixos/tests/docker-tools.nix`. If you need a new example image, you can add it to `pkgs/build-support/docker/examples.nix`.
If I understand it correctly, you can also use this to produce a multi-arch image. You can test this by merging a cross-compiled version of the same image. This should also go in `nixos/tests/docker-tools.nix`, not `nixos/tests/docker-tools-cross.nix` because that file is for tests that need to _run_ the cross-compiled image as well.
