From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libhandy_1: init at 1.0.2 (backport)
Date: Fri, 11 Dec 2020 20:12:10 +0000
Message-ID: <106680.rc541237065@nixpkgs.nixlore.dev>
In-Reply-To: <106680.patch.01fc60824129@nixpkgs.nixlore.dev>
References: <106680@nixpkgs.nixlore.dev> <106680.patch.01fc60824129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106680#discussion_r541237065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5154,6 +5154,9 @@ in
>  
>    libhandy = callPackage ../development/libraries/libhandy { };
>  
> +  # Needed for apps that still depend on the unstable verison of the library (not libhandy-1)
> +  libhandy_0 = callPackage ../development/libraries/libhandy/0.x.nix { };

I would do something like this, and then remove all of the fixup commits
```suggestion
  libhandy = libhandy_0;
  # stable branch
  libhandy_1 = callPackage ../development/libraries/libhandy { };
  # unstable verison of the library (not libhandy-1)
  libhandy_0 = callPackage ../development/libraries/libhandy/0.x.nix { };
```
