From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Sat, 08 Apr 2023 03:35:49 +0000
Message-ID: <224090.rc1161055594@nixpkgs.nixlore.dev>
In-Reply-To: <224090.rc1161042999@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.rc1161042999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1161055594
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -19,37 +18,34 @@ let
> [...]
>      };
> -    patches = flutter3Patches;
> +    patches = getPatches ./patches/flutter3;
>    };
>  
> -  v2 = flutterDrv {
> -    pname = "flutter";
> +  v2 = mkFlutter {

that is the plan, but
- this pr is already pretty large
- I couldn't get it to build yet
