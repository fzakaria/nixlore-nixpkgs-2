From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: enable cross-compilation
Date: Thu, 03 Aug 2023 21:32:07 +0000
Message-ID: <245420.rc1283740868@nixpkgs.nixlore.dev>
In-Reply-To: <245420.patch.6149d319158f@nixpkgs.nixlore.dev>
References: <245420@nixpkgs.nixlore.dev> <245420.patch.6149d319158f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245420#discussion_r1283740868
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
> @@ -17,14 +17,16 @@ in
> [...]
> +  strictDeps = true;
> +
>    CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
>  
>    buildPhase = ''
>      runHook preBuild
> -    chicken-install -cached -no-install ${lib.escapeShellArgs chickenInstallFlags}
> +    chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}

What is chicken's cross terminology? I'm a bit confused that we pass `-host` to match `hostPlatform`, but use `stdenv.cc` for `TARGET_C_COMPILER` which will produce binaries for `hostPlatform`, not `targetPlatform`.

What does `-host` mean for chicken and what does the lack thereof mean? Does it use autoconf terminology?
