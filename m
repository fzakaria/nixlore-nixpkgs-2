From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 21 Jun 2022 19:32:51 +0000
Message-ID: <158486.rc902994643@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901014454@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901014454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r902994643
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27258,7 +27258,11 @@ with pkgs;
> [...]
>    slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
>  
> -  singularity = callPackage ../applications/virtualization/singularity { };
> +  inherit (
> +    callPackage ../applications/virtualization/singularity/packages.nix { }
> +  ) singularity-legacy apptainer singularity-ce;
> +
> +  singularity = singularity-legacy;

Now `singularity` means Sylabs's fork.
