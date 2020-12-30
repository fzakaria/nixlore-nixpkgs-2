From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] akonadi: add missing kaccounts deps
Date: Wed, 30 Dec 2020 20:07:23 +0000
Message-ID: <107948.rc550313248@nixpkgs.nixlore.dev>
In-Reply-To: <107948.patch.eb6bdaa89b66@nixpkgs.nixlore.dev>
References: <107948@nixpkgs.nixlore.dev> <107948.patch.eb6bdaa89b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107948#discussion_r550313248
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15680,7 +15680,7 @@ in
>  
>      ### LIBRARIES
>  
> -    accounts-qt = callPackage ../development/libraries/accounts-qt { };
> +    accounts-qt = libsForQt5.callPackage ../development/libraries/accounts-qt { };

This needs `callPackage` because it is in `mkLibsForQt5`:

```suggestion
    accounts-qt = callPackage ../development/libraries/accounts-qt { };
```
