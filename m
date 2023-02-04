From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Sat, 04 Feb 2023 14:24:45 +0000
Message-ID: <214438.rc1096543093@nixpkgs.nixlore.dev>
In-Reply-To: <214438.rc1096396008@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.rc1096396008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1096543093
X-GitHub-Login: roberth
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

This is the right thing to do. We could probably move more bad examples. (but not in this pr :) )
