From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Fri, 08 Sep 2023 09:15:04 +0000
Message-ID: <253939.rc1319593315@nixpkgs.nixlore.dev>
In-Reply-To: <253939.patch.1e0561d78a3d@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev> <253939.patch.1e0561d78a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#discussion_r1319593315
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20687,7 +20687,7 @@ with pkgs;
>    # These are used when buiding compiler-rt / libgcc, prior to building libc.
>    preLibcCrossHeaders = let
>      inherit (stdenv.targetPlatform) libc;
> -  in     if libc == "msvcrt" then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
> +  in     if isMinGW then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers

```
error: undefined variable 'isMinGW'
```

```suggestion
  in     if stdenv.targetPlatform.isMinGW then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
```
