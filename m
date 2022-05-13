From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix i686 build
Date: Fri, 13 May 2022 14:26:06 +0000
Message-ID: <172866.rc872461182@nixpkgs.nixlore.dev>
In-Reply-To: <172866.patch.6eb4f210a5b7@nixpkgs.nixlore.dev>
References: <172866@nixpkgs.nixlore.dev> <172866.patch.6eb4f210a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172866#discussion_r872461182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,14 +12,13 @@ stdenv.mkDerivation rec {
>    };
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error";
> -  patches = [
> -    ./build-shared.patch
> +  patches = [ ./build-shared.patch ] ++ (lib.optional stdenv.isAarch32

```suggestion
  patches = [ ./build-shared.patch ] ++ lib.optionals stdenv.isAarch32 [
```
