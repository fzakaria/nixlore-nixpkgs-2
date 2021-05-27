From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Thu, 27 May 2021 21:05:35 +0000
Message-ID: <123712.rc640965586@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc639708254@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc639708254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r640965586
X-GitHub-Login: Mindavi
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

Fine with me. Done.
