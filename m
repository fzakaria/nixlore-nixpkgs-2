From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: fix glslc on aarch64-darwin
Date: Sat, 15 Oct 2022 14:06:29 +0000
Message-ID: <195466.rc996310983@nixpkgs.nixlore.dev>
In-Reply-To: <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
References: <195466@nixpkgs.nixlore.dev> <195466.patch.fe3b7c5e9dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195466#discussion_r996310983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
> @@ -42,7 +43,9 @@ in stdenv.mkDerivation rec {
>      ln -s ${spirv-headers} third_party/spirv-tools/external/spirv-headers
>    '';
>  
> -  nativeBuildInputs = [ cmake python3 ] ++ lib.optionals stdenv.isDarwin [ darwin.cctools ];
> +  nativeBuildInputs = [ cmake python3 ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.cctools ]

```suggestion
    ++ lib.optionals stdenv.isDarwin [ cctools ]
```
