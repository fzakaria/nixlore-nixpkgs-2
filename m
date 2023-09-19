From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: add missing whitespace in aarch64-darwin NIX_CFLAGS_COMPILE
Date: Tue, 19 Sep 2023 17:31:03 +0000
Message-ID: <256057.rc1330483282@nixpkgs.nixlore.dev>
In-Reply-To: <256057.patch.e62e7922830c@nixpkgs.nixlore.dev>
References: <256057@nixpkgs.nixlore.dev> <256057.patch.e62e7922830c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256057#discussion_r1330483282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -94,8 +94,13 @@ stdenv.mkDerivation rec {
>      export LD_LIBRARY_PATH=$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
>    '';
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unknown-warning-option"
> -    + lib.optionalString stdenv.isAarch64 "-Wno-error=format-security";
> +  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
> +    [ ] ++ lib.lists.optionals stdenv.cc.isClang [

```suggestion
    lib.optionals stdenv.cc.isClang [
```
