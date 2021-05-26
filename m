From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Wed, 26 May 2021 13:08:20 +0000
Message-ID: <123712.rc639708254@nixpkgs.nixlore.dev>
In-Reply-To: <123712.patch.dd28a8617d76@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.patch.dd28a8617d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r639708254
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -1,29 +1,43 @@
> [...]
>  }:
>  
>  let
>    version = "2.8.0";
>    inherit (lib) optional optionals optionalString;
>    mesonFeatureFlag = opt: b:
>      "-D${opt}=${if b then "enabled" else "disabled"}";
> +  withIntrospection = stdenv.buildPlatform == stdenv.hostPlatform;

I'd rather call this `isNativeCompilation`, so it's clear we only enable introspection if compiling natively.
