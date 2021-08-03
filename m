From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Tue, 03 Aug 2021 11:20:00 +0000
Message-ID: <98214.rc681666428@nixpkgs.nixlore.dev>
In-Reply-To: <98214.rc681661156@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev> <98214.rc681661156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#discussion_r681666428
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -13,7 +16,10 @@ let
>  
>      lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
>  
> -    agda = withPackages [] // { inherit withPackages; };
> +    agda = withPackages [] // {
> +      inherit withPackages;
> +      passthru.tests.all = withPackages (lib.filter (pkg: agdaPackages.lib.isUnbrokenAgdaPackage pkg) (lib.attrValues agdaPackages));

But this file doesn't have `self`. Maybe you mean a different place?
