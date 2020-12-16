From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 16 Dec 2020 06:05:38 +0000
Message-ID: <105709.rc544005109@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r544005109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    repo   = "yosys";
> +    rev    = "d8b2d1a2b1a93057678cf49bb8f0329f191faba1";
> +    sha256 = "1w8jnqzabvzixjllhb6ak2n2gmjvsn6qd996i7z70bsq5rgdkq9g";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ pkgconfig protobuf ];
> +  buildInputs = [ tcl readline libffi python3 bison flex protobuf zlib ];

I am not so sure where protobuf would go it could have both build tools and libraries.
If python3 is only used at build time it should also go to `nativeBuildInputs`.

```suggestion
  nativeBuildInputs = [ pkgconfig protobuf flex bison ];
  buildInputs = [ tcl readline libffi python3 protobuf zlib ];
```
