From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Tue, 20 Jun 2023 18:19:21 +0000
Message-ID: <238771.rc1235649106@nixpkgs.nixlore.dev>
In-Reply-To: <238771.rc1235443449@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.rc1235443449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235649106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -53,24 +60,28 @@ stdenv.mkDerivation rec {
>    '';
>    nativeBuildInputs = [
>      cmake
> +    pkg-config
>    ];
>  
>    passthru = {
> -    inherit mpi;

Hmm.. well indeed this is a breaking change. However, you can still access the `mpi` that was used when compiling `lammps` via `lammps.passthru.extraBuildInputs`. It's a list and not an attribute, but still.. Are you worried about the incompatibility in general? Perhaps we could `throw` an error message for those that relied on that attribute.
