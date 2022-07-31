From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biliass: 1.3.5 -> 1.3.4
Date: Sun, 31 Jul 2022 15:00:16 +0000
Message-ID: <184012.rc933999423@nixpkgs.nixlore.dev>
In-Reply-To: <184012@nixpkgs.nixlore.dev>
References: <184012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184012#discussion_r933999423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6987,6 +6987,13 @@ in {
> [...]
>  
> +  protobuf4_21 = callPackage ../development/python-modules/protobuf {
> +    disabled = isPyPy;
> +    # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
> +    doCheck = !isPy3k;
> +    protobuf = pkgs.protobuf3_21;
> +  };
> +

This is not allowed in pythoNPackages. Please do this locally in the package with python package set override.
