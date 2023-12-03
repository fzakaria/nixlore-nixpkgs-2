From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: Refactor, add myself as maintainer
Date: Sun, 03 Dec 2023 20:01:57 +0000
Message-ID: <246544.rc1413197327@nixpkgs.nixlore.dev>
In-Reply-To: <246544.rc1413182291@nixpkgs.nixlore.dev>
References: <246544@nixpkgs.nixlore.dev> <246544.rc1413182291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246544#discussion_r1413197327
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -1,49 +1,88 @@
> [...]
> +
> +    mkdir -p $out/{bin,share/sunvox}
> +    mv * $out/share/sunvox/
> +
> +  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    for binary in $(find $out/share/sunvox/sunvox/${bindir}/ -type f -executable); do
> +      ln -s $binary $out/bin/$(basename $binary)
> +    done

I don't see why we *must*, especially since we can't do it on Darwin, and properly cleaning everything up post-move is more cumbersome, but if you insist.
