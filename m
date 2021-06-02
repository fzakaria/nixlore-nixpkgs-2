From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 22:44:58 +0000
Message-ID: <125184.rc644367172@nixpkgs.nixlore.dev>
In-Reply-To: <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r644367172
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -72,12 +72,26 @@ let
> [...]
>      };
>  
> +    libllvm-polly = callPackage ./llvm {
> +      inherit llvm_meta;
> +      enablePolly = true;
> +    };
> +
> +    llvm-polly = tools.libllvm-polly.lib // { outputUnspecified = true; };

so the cross-version diff is minimized, can this be moved up? I was comparing the overall default.nix for LLVM 7, fwiw.
