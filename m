From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 18 Aug 2022 10:28:18 +0000
Message-ID: <186975.rc948961568@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r948961568
X-GitHub-Login: roberth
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

Syntax error. I was willing to take a risk with you to simplify the function and potentially break other users' code, but how could I do that if I'm the only one who cares to run the tests? I mean a mistake is easily made, but this problem has been around since you opened the PR and clearly you haven't tried to test the code then or when iterating.
This signals that I'm going to have to be very strict about this PR, and I'll have to spend a lot more time on it to basically do your job. Frankly, that's not something I can free up time for. Maybe you would like to be a dockerTools maintainer? I could help with that.
