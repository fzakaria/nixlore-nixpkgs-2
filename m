From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut: automatically build and import qemu image for docker
Date: Fri, 11 Jun 2021 07:38:27 +0000
Message-ID: <126537.rc649759945@nixpkgs.nixlore.dev>
In-Reply-To: <126537.patch.e2cd9eb5f0ee@nixpkgs.nixlore.dev>
References: <126537@nixpkgs.nixlore.dev> <126537.patch.e2cd9eb5f0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126537#discussion_r649759945
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -161,6 +160,14 @@ in
>            partOf = [ "buildsrht.service" ];
>            description = "builds.sr.ht worker service";
>            path = [ pkgs.openssh pkgs.docker ];
> +          preStart = ''
> +            # create and load qemu:latest image for docker

This seems rather expensive. Loading the entire image on every startup? Also are we sure the images are compatible? I am sure the original image provides some fancy entry point script that we don't
