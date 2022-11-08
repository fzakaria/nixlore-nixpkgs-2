From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 11:31:58 +0000
Message-ID: <198721.rc1016497423@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016497423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/adiak/default.nix b/pkgs/development/libraries/adiak/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # TODO how do these translate over (and is it needed)?
> +  # args.append("-DMPI_CXX_COMPILER=%s" % self.spec["mpi"].mpicxx)
> +  # args.append("-DMPI_C_COMPILER=%s" % self.spec["mpi"].mpicc)
> +  cmakeFlags = [
> +       "-DENABLE_MPI=${onOffBool withMPI}"
> +       "-DBUILD_SHARED_LIBS=${onOffBool shared}"
> +       "-DENABLE_TESTS=OFF"
> +  ];

```suggestion
  cmakeFlags = [
     "-DENABLE_MPI=${onOffBool withMPI}"
     "-DBUILD_SHARED_LIBS=${onOffBool shared}"
     "-DENABLE_TESTS=OFF"
  ];
```
