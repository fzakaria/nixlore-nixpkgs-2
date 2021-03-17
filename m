From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Wed, 17 Mar 2021 19:39:32 +0000
Message-ID: <116367.rc596328021@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc593994632@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc593994632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r596328021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +let
> +  # Removing recurseForDerivation prevents derivations of aliased attribute
> +  # set to appear while listing all the packages available.
> +  removeRecurseForDerivations = alias: with lib;
> +    if alias.recurseForDerivations or false then
> +      removeAttrs alias ["recurseForDerivations"]
> +    else alias;

I am not sure about the internals of pythonPackages. Fridh self assigned this so I leave it up to him.
