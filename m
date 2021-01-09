From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 23:53:41 +0000
Message-ID: <105709.rc554487647@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc554481845@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc554481845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554487647
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    owner  = "SymbiFlow";
> +    repo   = "yosys";
> +    rev    = "d8b2d1a2b1a93057678cf49bb8f0329f191faba1";
> +    sha256 = "1w8jnqzabvzixjllhb6ak2n2gmjvsn6qd996i7z70bsq5rgdkq9g";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ pkgconfig protobuf flex bison python3 ];

Well, it's actually not defined in aliases.nix, that's why:
https://github.com/NixOS/nixpkgs/blob/9ecd8455de97b646bdbbd47b269c3660e7022a47/pkgs/top-level/all-packages.nix#L12107

Seems to be from @zimbatm's backlog: abac6afe93a60c6078c7d86b93fbbace4da3b363
