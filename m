From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [staging-next] several gcc11 fixes
Date: Fri, 15 Apr 2022 16:33:05 +0000
Message-ID: <168797.rc851365379@nixpkgs.nixlore.dev>
In-Reply-To: <168797.patch.cc4c52b4b81d@nixpkgs.nixlore.dev>
References: <168797@nixpkgs.nixlore.dev> <168797.patch.cc4c52b4b81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168797#discussion_r851365379
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4621,7 +4621,9 @@ with pkgs;
>  
>    createrepo_c = callPackage ../tools/package-management/createrepo_c { };
>  
> -  cromfs = callPackage ../tools/archivers/cromfs { };
> +  cromfs = callPackage ../tools/archivers/cromfs {
> +    stdenv = stdenv.cc.isGNU then gcc10Stdenv else stdenv;

```suggestion
    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
```
