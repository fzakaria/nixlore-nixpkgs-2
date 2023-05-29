From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl2ps: drop mesa on darwin
Date: Mon, 29 May 2023 11:49:36 +0000
Message-ID: <234785.rc1209242078@nixpkgs.nixlore.dev>
In-Reply-To: <234785.patch.63fa43aeb29a@nixpkgs.nixlore.dev>
References: <234785@nixpkgs.nixlore.dev> <234785.patch.63fa43aeb29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234785#discussion_r1209242078
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl2ps/default.nix b/pkgs/development/libraries/gl2ps/default.nix
> @@ -23,9 +24,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      zlib
> +    libpng
> +  ] ++ lib.optionals stdenv.isLinux [

Let's aim to have working Mesa on other KMS/DRM OSes.

```suggestion
  ] ++ lib.optionals (!stdenv.isDarwin) [
```
