From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 04 Sep 2021 10:06:52 +0000
Message-ID: <136489.rc702265182@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r702265182
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12055,6 +12055,7 @@ with pkgs;
>  
>    inherit (callPackages ../development/compilers/nim { })
>      nim-unwrapped nimble-unwrapped nim;
> +  nimPackages = recurseIntoAttrs nim.pkgs;

maybe nimPackages should be a scope, which would allow to override nim, nimble or nim_builder.
