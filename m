From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Sat, 04 Feb 2023 00:07:31 +0000
Message-ID: <214438.rc1096396008@nixpkgs.nixlore.dev>
In-Reply-To: <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1096396008
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,6 +1,49 @@
> [...]
> -import ./make-test-python.nix ({ pkgs, ... }: {
> +import ./make-test-python.nix ({ pkgs, ... }:
> +let
> +  # nixpkgs#214434: dockerTools.buildImage fails to unpack base images
> +  # containing duplicate rootfs diffs when those duplicate tarballs
> +  # appear under the manifest's 'Layers'. Docker can generate images
> +  # like this even though dockerTools does not.
> +  repeatedLayerTestImage =

It looks like all other images involved in our tests come from `dockerTools`' `examples.nix`. I decided to define the image here instead because it's awkward and seems like a poor example.

If there's a better place for this to go, I'd be happy to move it.
