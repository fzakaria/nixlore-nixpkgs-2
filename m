From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add example of using NixOS' etc
Date: Mon, 30 May 2022 15:22:34 +0000
Message-ID: <175474.rc884932773@nixpkgs.nixlore.dev>
In-Reply-To: <175474.rc884919538@nixpkgs.nixlore.dev>
References: <175474@nixpkgs.nixlore.dev> <175474.rc884919538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175474#discussion_r884932773
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -419,5 +419,10 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>              "docker rmi layered-image-with-path",
>          )
>  
> +    with subtest("etc"):
> +        docker.succeed("${examples.etc} | docker load")

It's actually a script, so the current thing works.
It's more efficient to use `streamLayeredImage` than `buildLayeredImage` because we don't have to store and later GC the image.
