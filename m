From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Sun, 21 Aug 2022 17:28:22 +0000
Message-ID: <186975.rc950877219@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc948961568@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc948961568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r950877219
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -123,6 +123,14 @@ rec {
> [...]
> +  # Same example again, but this time specify an os, an arch and a cpu variant
> +  busyboxFromDockerHub = pkgsCross.armv7l-hf-multiplatform.pullImage {
> +    imageName = "docker.io/library/busybox";
> +    imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
> +    sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
> +    finalImageName = "docker.io/library/busybox";
> +    finalImageTag = "stable-uclibc";
> +  }

After a bit of trouble configuring my remote builder, I could finally run all the tests successfully, even the cross-compilation one!
