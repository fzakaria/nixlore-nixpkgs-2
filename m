From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 14:58:38 +0000
Message-ID: <242655.rc1258398233@nixpkgs.nixlore.dev>
In-Reply-To: <242655.rc1258380449@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev> <242655.rc1258380449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655#discussion_r1258398233
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -247,9 +247,9 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      memcached = callPackage ../development/php-packages/memcached { };
>  
> -    mongodb = pkgs.darwin.apple_sdk_11_0.callPackage ../development/php-packages/mongodb {
> -      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) Security;
> -      inherit (pkgs.darwin.apple_sdk_11_0) Libsystem;
> +    mongodb = callPackage ../development/php-packages/mongodb {
> +      inherit (pkgs.darwin.apple_sdk_11_0) stdenv;

You're right, I added 
![image](https://github.com/NixOS/nixpkgs/assets/252042/f6f8d989-d6fb-49ff-8451-6714495732ce)

and

![image](https://github.com/NixOS/nixpkgs/assets/252042/a5389317-3a43-4381-b36c-b6fc74e1334d)

And now I get an error trying to evaluate it.

I guess I can get rid of it?
