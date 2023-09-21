From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:30:20 +0000
Message-ID: <255086.rc1333659405@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333659405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -143,7 +257,10 @@ in
>  
>    config = {
>  
> -    environment.systemPackages = requiredPackages ++ config.environment.defaultPackages;
> +    environment.systemPackages = lib.mkMerge [
> +      requiredPackages
> +      config.environment.defaultPackages
> +    ];

`defaultPackages` is exactly where this change shines, because the only reason `defaultPackages` was introduces is to be able to turn off packages installed by default! The default packages should definitely be changed to use the new attribute set definitions, so that its definitions can be overridden.
