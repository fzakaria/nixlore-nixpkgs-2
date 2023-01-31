From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmvs: move binaries to correct location
Date: Tue, 31 Jan 2023 19:32:52 +0000
Message-ID: <212242.rc1092389468@nixpkgs.nixlore.dev>
In-Reply-To: <212242.patch.e6276c1d1991@nixpkgs.nixlore.dev>
References: <212242@nixpkgs.nixlore.dev> <212242.patch.e6276c1d1991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212242#discussion_r1092389468
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
> @@ -18,12 +38,34 @@ stdenv.mkDerivation rec {
> [...]
> +    opencv
> +    openmp
> +    vcg
> +  ];
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
> +  postFixup = ''

this should be postInstall. The default fixup phase has some logic that depends on the location of files, so it's better if they are already at their right place.
