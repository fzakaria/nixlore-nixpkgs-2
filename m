From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 18 Aug 2022 13:32:46 +0000
Message-ID: <186975.rc949138902@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc948961568@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc948961568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r949138902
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

Hi, I'm really sorry about that, to be honest, I'm not able to easily run the tests right now and I am still a beginner, but I know it's not the good answer.
I took the time to re-run all the tests / examples and everything is working now except the cross-compilation test that fails, but if understand well according to your comment in the file, I don't have a compatible remote builder for the moment (I will try to do it in the near future), so everythings seems okay.
Sorry again 😖
