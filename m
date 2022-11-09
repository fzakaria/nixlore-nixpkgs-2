From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 09 Nov 2022 12:30:54 +0000
Message-ID: <158486.rc1017875580@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901012661@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901012661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1017875580
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,83 @@
> [...]
> +      defaultText = "pkgs.singularity";
> +      description = ''
> +        Singularity package to override and install. Typical values are
> +        pkgs.singularity, pkgs.singularity-legacy, pkgs.apptainer, and pkgs.singularity-ce.
> +      '';
> +      type = types.package;
> +    };
> +    packageOverriden = mkOption {

Just added an example use case of this option in the manual.

Combining with `nixpkgs.overlays`, it enables a user to make all the packages that depends on `singularity` or `apptainer` to use the overridden package.
