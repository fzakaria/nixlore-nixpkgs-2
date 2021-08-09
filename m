From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 10:46:31 +0000
Message-ID: <133202.rc685089040@nixpkgs.nixlore.dev>
In-Reply-To: <133202.rc684873687@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev> <133202.rc684873687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#discussion_r685089040
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/cryptpad/generate.sh b/pkgs/servers/web-apps/cryptpad/generate.sh
> @@ -1,11 +1,16 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i bash  -I nixpkgs=../../../.. -p nodePackages.node2nix nodePackages.bower2nix
> +#! nix-shell -i bash  -I nixpkgs=../../../.. -p nodePackages.node2nix -p nix
> +
> +cryptpadSrc=$(nix eval '(import ../../../.. {}).cryptpad.src' --raw)
> +echo "cryptpad src: $cryptpadSrc"
> +
> +nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/tarball/18.03 -p nodePackages.bower2nix --run "bower2nix $cryptpadSrc/bower.json bower-packages.nix"

Potentially node-10 is working and available on master. Dave just said he is going to have a look.
