From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:49:53 +0000
Message-ID: <256590.rc1340653746@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340501778@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340501778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340653746
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -1,16 +1,40 @@
> [...]
>  }:
>  
>  appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
> -  let arch = if stdenv.isx86_64 then "x86_64" else "arm64";
> +  let
> +    inherit (stdenv) hostPlatform targetPlatform;
> +    arch = stdenv.hostPlatform.darwinArch;
> +    targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";

It should, but we can’t touch `cc` without causing an infinite recursion.
