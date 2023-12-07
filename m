From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:22:50 +0000
Message-ID: <258614.rc1418153143@nixpkgs.nixlore.dev>
In-Reply-To: <258614.rc1418146013@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.rc1418146013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418153143
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -0,0 +1,359 @@
> [...]
> +        targetLlvmLibraries.compiler-rt
> +      ];
> +      extraBuildCommands = mkExtraBuildCommands cc;
> +      nixSupport.cc-cflags = [
> +        "-rtlib=compiler-rt"
> +        "-B${targetLlvmLibraries.compiler-rt}/lib"
> +        "-nostdlib++"
> +      ];

I've seen them removed, but I think these flags are still needed. Current ones in LLVM 16:

```nix
      nixSupport.cc-cflags =
        [
          "-rtlib=compiler-rt"
          "-B${targetLlvmLibraries.compiler-rt}/lib"
          "-nostdlib++"
        ]
        ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions"
```
