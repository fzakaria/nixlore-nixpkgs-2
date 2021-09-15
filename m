From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 15 Sep 2021 02:21:15 +0000
Message-ID: <128749.rc708786754@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r708786754
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> +{ lib, stdenvNoCC, makeWrapper, nodejs }:
> +
> +{ src
> +, hash ? ""
> +, sha256 ? ""
> +, name ? null
> +, production ? true

perhaps the default should be false here ?
My impression is that fetchNodeModules will fetch the node_modules. There is therefore a high chance that people will use those dependencies to build something. Building will require dev dependencies. I don't see a context in which it would make sense to not have the dev dependencies in the node_modules (since you won't be able to build the related project with it). Actually if you want to optimize the closure size, you might want to first have a dev dependencies, build the project then replace the node_modules folder with only production dependencies.
