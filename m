From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Thu, 02 Sep 2021 14:03:43 +0000
Message-ID: <135479.rc701115951@nixpkgs.nixlore.dev>
In-Reply-To: <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r701115951
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livesplit-core/default.nix b/pkgs/development/libraries/livesplit-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoSha256 = "1g3x9aaq108lnk1yvyhqkwyzwfxias12z2bkbi8s8qyk3z3vgg22";
> +
> +  cargoBuildFlags = [ "-p" (if dynamicLib then "cdylib" else "staticlib") ];
> +
> +  postBuild = lib.optionalString generateBindings ''
> +    echo "Generating bindings..."
> +
> +    cd capi/bind_gen

It would be slightly nicer to use `pushd` and `popd` here, but that's just a tiny nit.
