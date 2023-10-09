From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Mon, 09 Oct 2023 17:42:29 +0000
Message-ID: <259068.rc1350608581@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.5a623156afb5@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.5a623156afb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1350608581
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -38,13 +38,13 @@ final: prev: let
>      + ".tar.gz";
>  
>    tensorRTVersions = {
> -    "8.6.0" = [
> +    "8.6.1" = [

We might want to upgrade from `tensorrtVersions : TRTVersion -> Source` to `TRTVersion -> CUDAVersion -> Source` to `[(TRTVersion, CUDAVersion, Source)]`, and we need to document a way for users to override the scope with their own trt version, out of tree. OTOH, https://github.com/NixOS/nixpkgs/pull/256324 right now is experimenting on solving a similar problem (using `evalModules`) so maybe we don't refactor until we see how that plays out
