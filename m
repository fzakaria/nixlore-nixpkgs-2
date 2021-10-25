From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:39:59 +0000
Message-ID: <142602.rc735379741@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.75fd86fb25a0@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.75fd86fb25a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735379741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -58,11 +58,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkg-config autoconf ];
> +  nativeBuildInputs = [ pkg-config autoconf ]
> +    ++ lib.optional cupsSupport cups;
>    buildInputs =
>      [ zlib expat openssl

```suggestion
  buildInputs = [
    zlib expat openssl
```
