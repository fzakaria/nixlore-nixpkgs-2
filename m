From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Tue, 20 Jun 2023 15:28:47 +0000
Message-ID: <238771.rc1235443449@nixpkgs.nixlore.dev>
In-Reply-To: <238771.patch.4a64b8d9f305@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.patch.4a64b8d9f305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235443449
X-GitHub-Login: markuskowa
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

This allows you to access the corresponding MPI package that the application was built with. When you remove it, you lose that access. 
I.e. you could overwise run `nix-shell -p lammps lamps.passthru.mpi --run mpirun lammps ...`.
