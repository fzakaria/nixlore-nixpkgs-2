From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 00:14:51 +0000
Message-ID: <113230.rc576479155@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576477972@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576477972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576479155
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ${lib.optionalString stdenv.isLinux (''
> +    patchelf \
> +      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $out/bin/go
> +    '')}
> +  '' ;
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" ];

Copy pasted these from `srcOnly`, which is what I used as a starting point locally.

It works without, so I've dropped it 👍
