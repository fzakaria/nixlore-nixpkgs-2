From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Tue, 25 Apr 2023 12:54:22 +0000
Message-ID: <220204.rc1176474287@nixpkgs.nixlore.dev>
In-Reply-To: <220204.rc1141326802@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.rc1141326802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1176474287
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -39,6 +39,10 @@ let
>        (name: "${lib.getDev sharedLibDeps.${name}}/include/*")
>        (builtins.attrNames sharedLibDeps);
>  
> +  buildPkgs = if stdenv.buildPlatform.isx86_64 && stdenv.is32bit
> +    then buildPackages.pkgsi686Linux.buildPackages
> +    else buildPackages;

 Call package version used instead.
