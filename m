From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Mon, 04 Apr 2022 14:47:19 +0000
Message-ID: <167113.rc841825550@nixpkgs.nixlore.dev>
In-Reply-To: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r841825550
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1073,7 +1073,10 @@ with pkgs;
>  
>    ejson2env = callPackage ../tools/admin/ejson2env { };
>  
> -  davinci-resolve = callPackage ../applications/video/davinci-resolve { };
> +  davinci-resolvePackages = callPackage ../applications/video/davinci-resolve { };
> +
> +  davinci-resolve = davinci-resolvePackages.stable;
> +  davinci-resolve_beta = davinci-resolvePackages.beta;

```suggestion
  davinci-resolve-beta = davinci-resolvePackages.beta;
```

Can you use the names that are used on [repology](https://repology.org/projects/?search=davinci-resolve&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=)? This way the package can potentially get auto-updates and it's more consistent for users.
