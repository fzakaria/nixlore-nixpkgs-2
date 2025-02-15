From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprime-primenet: init at 30.19
Date: Sat, 15 Feb 2025 09:30:07 +0000
Message-ID: <242600.rc1957076236@nixpkgs.nixlore.dev>
In-Reply-To: <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
References: <242600@nixpkgs.nixlore.dev> <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242600#discussion_r1957076236
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprime-primenet/package.nix b/pkgs/by-name/mp/mprime-primenet/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  inherit version;
> +
> +  # src handled in non-standard way to allow for the hashes for fetchurl of the
> +  # tarballs to match the checksums published on mersenne.org
> +  src = tarball;
> +  unpackPhase = ''
> +    cp $src $(echo $src | cut --delimiter=- --fields=2-)
> +  '';

Why not `tar xf $src` in unpackPhase? And set `dontBuild = true` instead of overriding buildPhase?
