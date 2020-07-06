From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Mon, 06 Jul 2020 00:04:15 +0000
Message-ID: <91428.rc449934016@nixpkgs.nixlore.dev>
In-Reply-To: <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449934016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ufetch-nixos";
> +  src = ./ufetch-nixos;
> +
> +  phases = "installPhase";
> +
> +  installPhase = ''
> +    mkdir -p $out

The script should be installed to `$out/bin` so that installing the package adds it on path.

You can use [`install`](https://linux.die.net/man/1/install) command `install -D $src  $out/bin/ufetch`, which will create the directory at the same time.
