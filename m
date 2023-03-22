From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:29:53 +0000
Message-ID: <217428.rc1145310124@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145310124
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20075,12 +20072,14 @@ with pkgs;
> [...]
> -    nixStoreDir = config.nix.storeDir or builtins.storeDir;
> -    inherit (darwin) cctools;
> -  };
> +  gobject-introspection-unwrapped =
> +    callPackage ../development/libraries/gobject-introspection {
> +      nixStoreDir = config.nix.storeDir or builtins.storeDir;
> +      inherit (darwin) cctools;
> +    };

Probably best not to reformat code you aren't otherwise touching.
