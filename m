From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 16 Dec 2020 06:11:59 +0000
Message-ID: <105709.rc544009796@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r544009796
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig protobuf ];
> +  buildInputs = [ tcl readline libffi python3 bison flex protobuf zlib ];
> +
> +  cc = if stdenv.cc.isClang then "clang" else "gcc";
> +  cxx = if stdenv.cc.isClang then "clang++" else "g++";
> +
> +  makeFlags = [
> +    "LD=${cxx}"

If you really want c++:

```suggestion
    "LD=${stdenv.cc.targetPrefix}c++"
```

Otherwise:

```suggestion
    "LD=${stdenv.cc.targetPrefix}ld"
```
