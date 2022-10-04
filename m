From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Tue, 04 Oct 2022 15:21:28 +0000
Message-ID: <186975.rc987020446@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985473892@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985473892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r987020446
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -123,7 +123,14 @@ rec {
> [...]
> +  # Same example again, but this time specify an os, an arch and a cpu variant
> +  busyboxFromDockerHub = pkgsCross.armv7l-hf-multiplatform.dockerTools.pullImage {
> +    imageName = "docker.io/library/busybox";
> +    imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
> +    sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
> +    finalImageName = "docker.io/library/busybox";
> +    finalImageTag = "stable-uclibc";
> +  };

There's `nixos/tests/docker-tools-cross.nix`, which uses a remote builder to cross compile to the system where the test runs. It's a bit mind bending, because the construction of the test starts with the host system rather than the build system, which is a bit unintuitive, but it works. Sadly, ofborg can't run it, because you need an appropriate remote builder to run it yourself. The ofborg builders aren't configured that way. Hydra does run the test and it works. https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.docker-tools-cross.x86_64-linux
