From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truecrack: init at 3.6
Date: Sat, 19 Jun 2021 23:22:50 +0000
Message-ID: <127518.rc654851957@nixpkgs.nixlore.dev>
In-Reply-To: <127518.patch.6a8342b2a4d2@nixpkgs.nixlore.dev>
References: <127518@nixpkgs.nixlore.dev> <127518.patch.6a8342b2a4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127518#discussion_r654851957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/truecrack/default.nix b/pkgs/tools/security/truecrack/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = lib.optionals cudaSupport [
> +    cudatoolkit
> +  ];
> +
> +  cc = "gcc";
> +  buildPhase = "make prefix=$out CC=${cc} -j $NIX_BUILD_CORES";
> +  installPhase = "make prefix=$out CC=${cc} install";

CC should already be defined
```suggestion
   installFlags = [ "prefix=$(out)" ];
   enabledParallelBuilding = true;
```
