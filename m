From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 09:43:20 +0000
Message-ID: <206995.rc1071980971@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.ef3daffc8807@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.ef3daffc8807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071980971
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,48 +1,80 @@
> [...]
> -  buildInputs = [ cudatoolkit libpthreadstubs lapack blas ];
> +  buildInputs = [
> +    libpthreadstubs
> +    lapack
> +    blas
> +  ] ++ lib.optionals useCUDA [
> +    cudatoolkit
> +  ] ++ lib.optionals (!useCUDA) [

I prefer we use here a useROC flag and disable that by default to reduce the closure size.
