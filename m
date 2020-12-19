From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: treewide: splice more nested package sets
Date: Sat, 19 Dec 2020 10:52:51 +0000
Message-ID: <105374.rc546223970@nixpkgs.nixlore.dev>
In-Reply-To: <105374.patch.358d62868d92@nixpkgs.nixlore.dev>
References: <105374@nixpkgs.nixlore.dev> <105374.patch.358d62868d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105374#discussion_r546223970
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -131,6 +131,17 @@ in
>  
>    newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
>  
> +  makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
> +
> +  topProjectedSpliced = attr: {

Perhaps split `attr` on dots to allow for nested sets?
