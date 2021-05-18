From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Tue, 18 May 2021 14:55:01 +0000
Message-ID: <109838.rc634464163@nixpkgs.nixlore.dev>
In-Reply-To: <109838.rc634397013@nixpkgs.nixlore.dev>
References: <109838@nixpkgs.nixlore.dev> <109838.rc634397013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838#discussion_r634464163
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -45,6 +45,7 @@ in stdenv.mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=Release"
>    ] ++ lib.optionals (!cudaSupport) [
>      "-DETHASHCUDA=OFF" # on by default
> +    "-DCUDA_PROPAGATE_HOST_FLAGS=off"

Would probably be best to just put all of that in a ternary; i.e.

`++ if cudaSupport then [ ... ] else [ ... ];`
