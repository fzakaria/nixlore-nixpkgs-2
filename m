From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Mon, 03 Oct 2022 07:47:30 +0000
Message-ID: <186975.rc985473892@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r985473892
X-GitHub-Login: utdemir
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

Any chance we can have tests that compiles arm-images from x64 and vice versa to ensure that they run on the target platform? Or is it tested already via the pkgsCross machinery?
