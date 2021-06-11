From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut: automatically build and import qemu image for docker
Date: Fri, 11 Jun 2021 08:22:06 +0000
Message-ID: <126537.rc649787951@nixpkgs.nixlore.dev>
In-Reply-To: <126537.rc649759945@nixpkgs.nixlore.dev>
References: <126537@nixpkgs.nixlore.dev> <126537.rc649759945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126537#discussion_r649787951
X-GitHub-Login: misuzu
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

> This seems rather expensive. Loading the entire image on every startup?

I can add version check.
https://github.com/NixOS/nixpkgs/blob/5d6b601e171cddda680314dc8bad5b8f41068338/nixos/modules/services/misc/sourcehut/service.nix#L54
Is this approach would be acceptable? 

> I am sure the original image provides some fancy entry point script that we don't

It doesn't have any entry point scripts: https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/master/item/images/qemu/Dockerfile
