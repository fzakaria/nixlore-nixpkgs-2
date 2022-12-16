From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:26:01 +0000
Message-ID: <206421.rc1051085516@nixpkgs.nixlore.dev>
In-Reply-To: <206421.patch.9e0472e20658@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.patch.9e0472e20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051085516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/llvm.nix b/pkgs/development/compilers/llvm/rocm/llvm.nix
> @@ -25,73 +47,119 @@ let
> [...]
>    meta = with lib; {
>      description = "ROCm fork of the LLVM compiler infrastructure";
>      homepage = "https://github.com/RadeonOpenCompute/llvm-project";
> -    license = with licenses; [ ncsa ];
> +    license = with licenses; [ ncsa ] ++ extraLicenses;
>      maintainers = with maintainers; [ acowley lovesegfault ] ++ teams.rocm.members;
>      platforms = platforms.linux;
> +    broken = isBroken;

I don't think we need this. We can just overwrite meta.broken.
