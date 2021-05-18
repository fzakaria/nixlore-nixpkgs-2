From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Tue, 18 May 2021 04:47:10 +0000
Message-ID: <122665.rc634035462@nixpkgs.nixlore.dev>
In-Reply-To: <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r634035462
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11706,7 +11706,6 @@ in
>  
>    terra = callPackage ../development/compilers/terra {
>      llvmPackages = llvmPackages_6;

I just tested a build with this swapped to `llvmPackages_10` and it passes all tests. I strongly recommend switching that, because modern LLVM provides Web Assembly, among other advantages. Fundament needs that, for sure. It also provides better optimization passes and a newer JIT model.
