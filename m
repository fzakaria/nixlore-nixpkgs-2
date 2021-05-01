From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 17:17:29 +0000
Message-ID: <121402.rc624538459@nixpkgs.nixlore.dev>
In-Reply-To: <121402.patch.149a1cd6a852@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.patch.149a1cd6a852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624538459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3150,6 +3150,8 @@ in {
>  
>    hyppo = callPackage ../development/python-modules/hyppo { };
>  
> +  i2c-tools = callPackage ../os-specific/linux/i2c-tools/python.nix { };

please move the file to `pkgs/development/python-modules/i2c-tools/default.nix`. To be co-located with other python modules
```suggestion
  i2c-tools = callPackage pkgs/development/python-modules/i2c-tools {
    inherit (pkgs) i2c-tools;
  };
```
