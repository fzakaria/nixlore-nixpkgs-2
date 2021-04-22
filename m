From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: deduplicate by using haskellPackages
Date: Thu, 22 Apr 2021 18:37:01 +0000
Message-ID: <120237.rc618649224@nixpkgs.nixlore.dev>
In-Reply-To: <120237.patch.c3cc14ce4852@nixpkgs.nixlore.dev>
References: <120237@nixpkgs.nixlore.dev> <120237.patch.c3cc14ce4852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120237#discussion_r618649224
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9290,8 +9290,7 @@ in
>  
>    wsmancli = callPackage ../tools/system/wsmancli {};
>  
> -  wstunnel = haskell.lib.justStaticExecutables
> -    (haskellPackages.callPackage ../tools/networking/wstunnel {});
> +  wstunnel = throw "wstunnel has been removed in favor of haskellPackages.wstunnel";

Let's provide `wstunnel` in a backwards compatible way. Additionally this will require less downloading than the version from `haskellPackages` thanks to `justStaticExecutables` which removes the need to download unnecessary dependencies.

```suggestion
  wstunnel = haskell.lib.justStaticExecutables haskellPackages.wstunnel;
```
