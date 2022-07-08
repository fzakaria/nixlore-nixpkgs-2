From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 08 Jul 2022 19:37:09 +0000
Message-ID: <158486.rc917091985@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc916937966@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc916937966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r917091985
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # https://github.com/apptainer/apptainer/pull/495
> +    defaultToSuid = true;
> +
> +    extraDescription = " (previously known as Singularity)";
> +    extraMeta.homepage = "https://apptainer.org";
> +  }) { };
> +
> +  singularity = callPackage (callPackage ./generic.nix rec {

It should be `callPackage (import ...)`. Updated.

Here, `callPackage` accepts a function and try to fill the input arguments automatically.
