From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Sun, 11 Jul 2021 17:38:44 +0000
Message-ID: <129416.rc667513399@nixpkgs.nixlore.dev>
In-Reply-To: <129416.patch.b6e09527b294@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev> <129416.patch.b6e09527b294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#discussion_r667513399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
> @@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "GEN_PKG_CONFIG=y" ];
>  
> +  patches = [
> +    # Fix compatibility with Avro master branch
> +    (fetchpatch {
> +      url = "https://github.com/confluentinc/libserdes/pull/17.patch";

The hash of that URL could change in the future. Using the follow is advised. 

```suggestion
      url = "https://github.com/confluentinc/libserdes/commit/d7a355e712ab63ec77f6722fb5a9e8056e7416a2.patch";
```
