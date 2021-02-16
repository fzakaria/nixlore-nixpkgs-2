From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 20:14:39 +0000
Message-ID: <113244.rc577107579@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r577107579
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,166 @@
> [...]
> +        in ''
> +        mkdir -p /var/lib/images/logs
> +        pushd /var/lib/images
> +        rsync -cavu ${pkgs.sourcehut.buildsrht}/lib/images/ /var/lib/images
> +        chmod 0775 /var/lib/images
> +        chmod 0775 /var/lib/images/logs
> +        pushd nixos
> +        # Perform manually: ${pkgs.docker}/bin/docker build -t qemu -f qemu/Dockerfile .

Should this be advertised somewhere? Seems easy to miss currently...
