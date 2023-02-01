From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Wed, 01 Feb 2023 14:25:43 +0000
Message-ID: <213978.rc1093297107@nixpkgs.nixlore.dev>
In-Reply-To: <213978.rc1093288330@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev> <213978.rc1093288330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#discussion_r1093297107
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/go-modules.nix b/pkgs/applications/terminal-emulators/kitty/go-modules.nix
> @@ -0,0 +1,29 @@
> +{stdenv
> +, go
> +, git
> +, cacert
> +, src
> +, version
> +, vendorHash
> +}: stdenv.mkDerivation {

`buildGoModule` an `buildGoPackage` attempts to build the binary. This fails because the kitty executable and a functioning python must be present to generate some of the go code.
