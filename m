From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 21 Nov 2022 10:44:07 +0000
Message-ID: <189977.rc1027850706@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014418986@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014418986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1027850706
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -0,0 +1,681 @@
> [...]
> +    # TODO: Is there no source code for this available?
> +    cp -r ${CLTools_Executables}/usr/lib/arc $out/lib/arc
> +    ''}
> +  '';
> +
> +  preFixup = lib.optionalString stdenv.isLinux ''
> +    # This is cheesy, but helps the patchelf hook remove /build from RPATH.
> +    cd $NIX_BUILD_TOP

I combined the glue files in a `cmake-glue.nix`, and it also combines these shell snippets needed for installation.

EDIT: This was supposed to be a comment on https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014388344
