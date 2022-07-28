From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Thu, 28 Jul 2022 11:44:24 +0000
Message-ID: <179102.rc932114207@nixpkgs.nixlore.dev>
In-Reply-To: <179102.patch.a2a8cf5a7e75@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev> <179102.patch.a2a8cf5a7e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#discussion_r932114207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  # tcmalloc uses libunwind in a way that works correctly only on non-ARM linux
> -  buildInputs = lib.optional (stdenv.isLinux && !(stdenv.isAarch64 || stdenv.isAarch32)) libunwind;
> +  # tcmalloc uses libunwind in a way that works correctly only on non-ARM dynamically linked linux
> +  buildInputs = lib.optional (stdenv.isLinux && !(stdenv.isAarch64 || stdenv.isAarch32 || stdenv.hostPlatform.isStatic)) libunwind;

FYI

```suggestion
  buildInputs = lib.optional (stdenv.isLinux && !(stdenv.isAarch || stdenv.hostPlatform.isStatic)) libunwind;
```

after #183283 would be merged
