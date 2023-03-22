From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Wed, 22 Mar 2023 04:23:56 +0000
Message-ID: <221656.rc1144215196@nixpkgs.nixlore.dev>
In-Reply-To: <221656.r1351697910@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev> <221656.r1351697910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656#discussion_r1144215196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39239,7 +39239,7 @@ with pkgs;
>  
>    xrq = callPackage ../applications/misc/xrq { };
>  
> -  pynitrokey = callPackage ../tools/security/pynitrokey { };
> +  pynitrokey = python3Packages.callPackage ../tools/security/pynitrokey { };

```suggestion
  pynitrokey = callPackage ../tools/security/pynitrokey { };
```
We want to make it possible to override dependencies.
