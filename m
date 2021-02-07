From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sun, 07 Feb 2021 21:04:53 +0000
Message-ID: <98734.rc571695751@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r571695751
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25866,6 +25866,8 @@ in
>  
>    zathura = callPackage ../applications/misc/zathura { };
>  
> +  zerobin = python3Packages.callPackage ../applications/networking/zerobin { };

There's this rule of thumb that recommends using in this case:

```nix
  zerobin = callPackage ../.... { };
```

And use `python3Packages.buildPythonApplication` inside the expression.
