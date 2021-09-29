From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: test pullImage
Date: Wed, 29 Sep 2021 12:51:33 +0000
Message-ID: <139892.rc718478879@nixpkgs.nixlore.dev>
In-Reply-To: <139892.patch.16a4da912741@nixpkgs.nixlore.dev>
References: <139892@nixpkgs.nixlore.dev> <139892.patch.16a4da912741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139892#discussion_r718478879
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -95,6 +95,15 @@ rec {
> [...]
> +  # NOTE: Only use this for testing, or you'd be wasting a lot of time, network and space.
> +  testNixFromDockerHub = pkgs.invalidateFetcherByDrvHash pullImage {
> +    imageName = "nixos/nix";
> +    imageDigest = "sha256:85299d86263a3059cf19f419f9d286cc9f06d3c13146a8ebbb21b3437f598357";
> +    sha256 = "19fw0n3wmddahzr20mhdqv6jkjn1kanh6n2mrr08ai53dr8ph5n7";
> +    finalImageTag = "2.2.1";
> +    finalImageName = "nix";
> +  };

Should be moved but so should other attrs. Not going to do #139895 in this PR.
