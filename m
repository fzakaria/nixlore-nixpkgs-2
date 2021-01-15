From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:40:42 +0000
Message-ID: <109461.rc558427467@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.9a951db8462a@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.9a951db8462a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558427467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -46,17 +43,18 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config protobuf flex bison python3 ];
> -  buildInputs = [ tcl readline libffi python3 protobuf zlib ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ tcl readline libffi python3 bison flex protobuf zlib ];
>  
>    makeFlags = [ "ENABLE_PROTOBUF=1" "PREFIX=${placeholder "out"}"];
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
