From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add callPackageWithExtraSet
Date: Sun, 15 Jan 2023 20:00:49 +0000
Message-ID: <210970.rc1070677371@nixpkgs.nixlore.dev>
In-Reply-To: <210970.patch.74b21e9e7352@nixpkgs.nixlore.dev>
References: <210970@nixpkgs.nixlore.dev> <210970.patch.74b21e9e7352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210970#discussion_r1070677371
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -146,6 +146,21 @@ in
>  
>    newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
>  
> +  callPackageWithExtraSet = extraSetString:

it should take a `extraSetAttrpathList` but i had issues with converting the list from forEach to a set so i could `splicedPackages // extraSpliced` 

```nix
      extraSpliced = lib.forEach extraSetAttrpathList (extraSet: lib.attrByPath (lib.splitString "." extraSet) (throw "extraSet should be a attrpath relative to top-level") splicedPackages);
```
