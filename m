From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Fri, 07 Jul 2023 21:51:46 +0000
Message-ID: <242050.rc1256521291@nixpkgs.nixlore.dev>
In-Reply-To: <242050.rc1256481052@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev> <242050.rc1256481052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#discussion_r1256521291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -4,21 +4,58 @@
> [...]
> +    manifestAttribute =
> +      if manifestAttribute == null
> +      then systemToManifestAttributeOrDefault "linux-x86_64" system
> +      else manifestAttribute;
> +  };
>  in
> +let
> +  inherit (renames) manifestAttribute;

To avoid potential infinite recursion depending on Nix version
