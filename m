From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:17:05 +0000
Message-ID: <188272.rc958468949@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958468949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22220,6 +22220,12 @@ with pkgs;
>  
>    go2nix = callPackage ../development/tools/go2nix { };
>  
> +  gomod2nix = let
> +    builder = callPackage ../build-support/go/gomod2nix { };
> +  in callPackage (import ../development/tools/gomod2nix { inherit lib fetchFromGitHub; }) {

We can't use callPackage here instead of import, can we?
