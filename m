From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Fri, 25 Aug 2023 20:50:27 +0000
Message-ID: <251299.rc1306141331@nixpkgs.nixlore.dev>
In-Reply-To: <251299.rc1306031856@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.rc1306031856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1306141331
X-GitHub-Login: ghost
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

Nixpkgs doesn't allow both `build!=host` and `host!=target` at the same time.  So if `build==target` then it must be true that `build==host==target`.

But I guess that might not be true in the future so I have pushed bfc7413cfe6ec
