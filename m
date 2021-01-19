From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Tue, 19 Jan 2021 13:18:01 +0000
Message-ID: <105799.rc560168630@nixpkgs.nixlore.dev>
In-Reply-To: <105799.patch.fc3e6e68a4a9@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev> <105799.patch.fc3e6e68a4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#discussion_r560168630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/compiler-rt.nix b/pkgs/development/compilers/llvm/10/compiler-rt.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
>    ] ++ stdenv.lib.optionals (bareMetal) [
>      "-DCOMPILER_RT_OS_DIR=baremetal"
> +  ] ++ stdenv.lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
```

stdenv.lib is deprecated.
