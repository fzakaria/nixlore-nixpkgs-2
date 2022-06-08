From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:40:14 +0000
Message-ID: <176464.rc891839929@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891832187@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891832187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891839929
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17565,7 +17565,10 @@ with pkgs;
>    gns3-gui = gns3Packages.guiStable;
>    gns3-server = gns3Packages.serverStable;
>  
> -  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
> +  gobject-introspection = if (stdenv.hostPlatform != stdenv.targetPlatform)

i don't know but it looks like that file is for the bootstrapping
