From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Mon, 06 Feb 2023 17:14:59 +0000
Message-ID: <214438.rc1097677473@nixpkgs.nixlore.dev>
In-Reply-To: <214438.rc1096539967@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.rc1096539967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1097677473
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,6 +1,49 @@
>  # this test creates a simple GNU image with docker tools and sees if it executes
>  
> -import ./make-test-python.nix ({ pkgs, ... }: {
> +import ./make-test-python.nix ({ pkgs, ... }:
> +let
> +  # nixpkgs#214434: dockerTools.buildImage fails to unpack base images
> +  # containing duplicate rootfs diffs when those duplicate tarballs

I'd been thinking of a "layer" as the combination of a rootfs diff along with some associated metadata that sets up things like environment variables, the entrypoint, etc. (ie, the subdirectories inside the image tarball).

AFAIK, the two get used kind of interchangeably (the `"Layers"` list in the manifest JSON actually seems to contain only the rootfs diffs), so I don't think there's any harm in just calling this "layers." Thanks for the suggestion!
