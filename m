From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:24:50 +0000
Message-ID: <158486.rc901012661@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901012661
X-GitHub-Login: SuperSandro2000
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

I am not sure why we need this option at all. The wrapper should always be added if enableSuid is true. Adding an extra level of indirection makes things just more complicated.
