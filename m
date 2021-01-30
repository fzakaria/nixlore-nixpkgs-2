From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 6.7 -> 6.8.1
Date: Sat, 30 Jan 2021 17:32:46 +0000
Message-ID: <111311.rc567279665@nixpkgs.nixlore.dev>
In-Reply-To: <111311.rc567262407@nixpkgs.nixlore.dev>
References: <111311@nixpkgs.nixlore.dev> <111311.rc567262407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111311#discussion_r567279665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -88,7 +88,7 @@ let
>    '';
>  
>    # The default one still uses jdk8 (#89731)
> -  gradle_6 = (gradleGen.override (old: { java = jdk; })).gradle_6_7;
> +  gradle_6 = (gradleGen.override (old: { java = jdk; })).gradle_6_8;

Sure, @fgaz and I will discuss it and tell you when we have a good solution.

I think we should keep it set to a fixed version, so that we are notified when the version changes, because it's not so unlikely that gradle updates break the fixed-output derivation build without us noticing.
@fgaz do you agree or would you prefer to set it to latest regardless and just look out for gradle updates carefully?
