From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 22:04:35 +0000
Message-ID: <109461.rc558617038@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558427345@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558427345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558617038
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -46,17 +43,18 @@ stdenv.mkDerivation rec {
>    };
>  
>    enableParallelBuilding = true;
> -  nativeBuildInputs = [ pkg-config protobuf flex bison python3 ];
> -  buildInputs = [ tcl readline libffi python3 protobuf zlib ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ tcl readline libffi python3 bison flex protobuf zlib ];

`python3` and `protobuf` must be linked to in this case (they are used at runtime), so leaving them in `buildInputs` is fine. `flex` and `bison` have been moved, however.
