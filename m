From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: fix build on darwin
Date: Sat, 15 Oct 2022 15:23:36 +0000
Message-ID: <195707.rc996319696@nixpkgs.nixlore.dev>
In-Reply-To: <195707.patch.aefa37757b2b@nixpkgs.nixlore.dev>
References: <195707@nixpkgs.nixlore.dev> <195707.patch.aefa37757b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195707#discussion_r996319696
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -1,12 +1,21 @@
> [...]
>  , cmake
>  , llvmPackages
>  , pkg-config
>  }:
>  
> +let
> +  clangGCC = runCommand "clang-gcc" {} ''
> +    #!${stdenv.shell}

?
