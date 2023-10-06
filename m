From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.celery-singleton: enable redis tests
Date: Fri, 06 Oct 2023 10:20:11 +0000
Message-ID: <259045.rc1348529451@nixpkgs.nixlore.dev>
In-Reply-To: <259045.patch.9f8a5c59cc89@nixpkgs.nixlore.dev>
References: <259045@nixpkgs.nixlore.dev> <259045.patch.9f8a5c59cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259045#discussion_r1348529451
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1815,7 +1815,9 @@ self: super: with self; {
>  
>    celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
>  
> -  celery-singleton = callPackage ../development/python-modules/celery-singleton { };
> +  celery-singleton = (callPackage ../development/python-modules/celery-singleton {
> +    redisServer = pkgs.redis;
> +  });

```suggestion
  celery-singleton = callPackage ../development/python-modules/celery-singleton {
    redisServer = pkgs.redis;
  };
```
