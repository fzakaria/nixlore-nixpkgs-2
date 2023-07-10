From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.mongodb: 1.15.0 -> 1.16.1
Date: Mon, 10 Jul 2023 11:07:01 +0000
Message-ID: <242366.rc1258086962@nixpkgs.nixlore.dev>
In-Reply-To: <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
References: <242366@nixpkgs.nixlore.dev> <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242366#discussion_r1258086962
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -244,7 +244,10 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      memcached = callPackage ../development/php-packages/memcached { };
>  
> -    mongodb = callPackage ../development/php-packages/mongodb { };
> +    mongodb = pkgs.darwin.apple_sdk_11_0.callPackage ../development/php-packages/mongodb {
> +      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) Security;
> +      inherit (pkgs.darwin) CommonCrypto;

```suggestion
      inherit (pkgs.darwin.apple_sdk_11_0) Libsystem;
```
