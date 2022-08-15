From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Mon, 15 Aug 2022 13:11:58 +0000
Message-ID: <179102.rc945715163@nixpkgs.nixlore.dev>
In-Reply-To: <179102.patch.7c86ef16ed76@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev> <179102.patch.7c86ef16ed76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#discussion_r945715163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
> @@ -23,16 +27,19 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ cmake ninja ];
>  
> -  checkInputs = [ gtest ];
> -
>    # Required for case-insensitive filesystems ("BUILD" exists)
>    dontUseCmakeBuildDir = true;
>  
>    cmakeFlags = [

```suggestion
  cmakeFlags = let
    libExt = stdenv.hostPlatform.extensions.library;
  in
  [
```
