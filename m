From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-mpi: init at 2021.8.0
Date: Mon, 22 May 2023 23:30:09 +0000
Message-ID: <223471.rc1201294919@nixpkgs.nixlore.dev>
In-Reply-To: <223471.patch.dff586795569@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev> <223471.patch.dff586795569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471#discussion_r1201294919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-mpi/default.nix b/pkgs/development/libraries/intel-mpi/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    url = "https://yum.repos.intel.com/oneapi/intel-oneapi-mpi-devel-${version}-${version}-${rel}.x86_64.rpm";
> +    sha256 = "sha256-e4Kx1EUzZ5B9tac/TWzJf0qUA++TpdntM+H/4UAL4VQ=";
> +  };
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "intel-mpi";
> +  inherit version;
> +  dontUnpack = true;  # unpack using rpmextract

```suggestion
```
in unpackPhase because using buildPhase is a bit weird
