From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 19:20:44 +0000
Message-ID: <112614.rc574008741@nixpkgs.nixlore.dev>
In-Reply-To: <112614.rc573574455@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev> <112614.rc573574455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#discussion_r574008741
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/symbiyosys/default.nix b/pkgs/applications/science/logic/symbiyosys/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation {
>  
>      substituteInPlace sbysrc/sby_core.py \
>        --replace '##yosys-program-prefix##' '"${yosys}/bin/"'
> +
> +    substituteInPlace sbysrc/sby.py \

Hm, not out of the box, because the source line is `/usr/bin/env python3` and nix's python3 package only has `python`, not `python3`, so the patching is a no-op. Is there an obvious way around that? I don't see any options for this in the patchShebangs source.
