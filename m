From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: add option to have gold as ld
Date: Wed, 28 Jun 2023 19:53:57 +0000
Message-ID: <239247.rc1245691769@nixpkgs.nixlore.dev>
In-Reply-To: <239247.rc1238980567@nixpkgs.nixlore.dev>
References: <239247@nixpkgs.nixlore.dev> <239247.rc1238980567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239247#discussion_r1245691769
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18116,7 +18116,7 @@ with pkgs;
>    in     if linker == "lld"     then llvmPackages.bintools-unwrapped
>      else if linker == "cctools" then darwin.binutils-unwrapped
>      else if linker == "bfd"     then binutils-unwrapped
> -    else if linker == "gold"    then binutils-unwrapped
> +    else if linker == "gold"    then binutils-unwrapped.override { enableGoldDefault = true; }

oh i can just do 
`:b (import ./. { localSystem = { system = "x86_64-linux"; }; crossSystem = { system = "aarch64-linux"; linker = "gold"; }; }).bash`
