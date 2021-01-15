From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:56:44 +0000
Message-ID: <109461.rc558437266@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558427345@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558427345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558437266
X-GitHub-Login: CajuM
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

```suggestion
  nativeBuildInputs = [ pkg-config protobuf flex bison python3 ];
  buildInputs = [ tcl readline libffi python3 protobuf zlib ];
```

protobuf and python3 are required at build-time
