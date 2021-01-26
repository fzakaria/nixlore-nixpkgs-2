From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Tue, 26 Jan 2021 08:10:24 +0000
Message-ID: <110832.rc564316544@nixpkgs.nixlore.dev>
In-Reply-To: <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r564316544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2903,7 +2903,13 @@ in {
> [...]
> -  hg-git = callPackage ../development/python-modules/hg-git { };
> +
> +  hg-git = if isPy3k then
> +    (callPackage ../development/python-modules/hg-git { };)
> +  else
> +    (callPackage ../development/python-modules/hg-git/0.8.2.nix { };
> +      hg-git = pkgs.libvirt_5_9_0;
> +    );

```suggestion
  hg-git = hg-git-0.9;

  hg-git-0.8 = callPackage ../development/python-modules/hg-git/0.8.2.nix { };
  
  hg-git-0.9 = callPackage ../development/python-modules/hg-git { };
```
