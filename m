From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 18:29:03 +0000
Message-ID: <107056.rc716081883@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc716071274@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc716071274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716081883
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +, libgeotiff
> +, libjpeg
> +, enableLibtirpc ? stdenv.isLinux, libtirpc
> +, pythonInterpreter ? python3, python3
> +, enableMPI ? (stdenv.isLinux || stdenv.isDarwin)
> +# Choose mpich because of it builds on aarch and darwin
> +, libraryMPI ? mpich
> +, mpich

I renamed it `mpi`, specify it as `mpich` in `all-packages.nix`, and pass it through if `enableMPI`.
