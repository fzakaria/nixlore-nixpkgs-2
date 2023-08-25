From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Fri, 25 Aug 2023 18:46:20 +0000
Message-ID: <251299.rc1306031856@nixpkgs.nixlore.dev>
In-Reply-To: <251299.patch.b4ca0a924bb0@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.patch.b4ca0a924bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1306031856
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -98,8 +98,8 @@ stageFuns: let
>      thisStage =
>        if args.__raw or false
>        then args'
> -      else allPackages ((builtins.removeAttrs args' ["selfBuild"]) // {
> -        actuallySplice = !(args.selfBuild or true);
> +      else allPackages (args' // {
> +        actuallySplice = thisStage.stdenv.buildPlatform != thisStage.stdenv.targetPlatform;

No need to check hostPlatform too?
