From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: apply CVE patch
Date: Sat, 29 Jul 2023 18:38:23 +0000
Message-ID: <246057.rc1278357954@nixpkgs.nixlore.dev>
In-Reply-To: <246057.patch.1b78e939aa8f@nixpkgs.nixlore.dev>
References: <246057@nixpkgs.nixlore.dev> <246057.patch.1b78e939aa8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246057#discussion_r1278357954
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
> @@ -90,7 +91,14 @@ stdenv.mkDerivation rec {
>          hash = "sha256-QeD2o6uz9r5vc3Scs1oRKYZ+aNH+01TSxLBj71ssfj4=";
>        };
>  
> -      patches = (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));
> +      patches = (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches)) ++ [
> +        (fetchpatch {
> +          url = "https://github.com/pjsip/pjproject/commit/d1c5e4da5bae7f220bc30719888bb389c905c0c5.patch";

```suggestion
          name = "CVE-2023-27585.patch";
          url = "https://github.com/pjsip/pjproject/commit/d1c5e4da5bae7f220bc30719888bb389c905c0c5.patch";
```
