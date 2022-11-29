From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: fix shebangs
Date: Tue, 29 Nov 2022 18:10:51 +0000
Message-ID: <203632.rc1035101326@nixpkgs.nixlore.dev>
In-Reply-To: <203632.patch.b2de2b8d5b34@nixpkgs.nixlore.dev>
References: <203632@nixpkgs.nixlore.dev> <203632.patch.b2de2b8d5b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203632#discussion_r1035101326
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/include-what-you-use/default.nix b/pkgs/development/tools/analysis/include-what-you-use/default.nix
> @@ -10,7 +10,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = with llvmPackages; [ cmake llvm.dev llvm python3];
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  nativeBuildInputs = with llvmPackages; [ cmake llvm.dev llvm python3 ];
>    buildInputs = with llvmPackages; [ libclang clang-unwrapped ];

```suggestion
  buildInputs = with llvmPackages; [ libclang clang-unwrapped python3 ];
```

so when cross-compiling the files will have host shebangs
