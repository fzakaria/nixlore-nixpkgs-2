From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list mesonFlags
Date: Wed, 06 Jul 2022 09:12:54 +0000
Message-ID: <180302.rc914608503@nixpkgs.nixlore.dev>
In-Reply-To: <180302.patch.ca2ca8b194d6@nixpkgs.nixlore.dev>
References: <180302@nixpkgs.nixlore.dev> <180302.patch.ca2ca8b194d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180302#discussion_r914608503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -394,7 +394,20 @@ else let
>            [binaries]
>            llvm-config = 'llvm-config-native'
>          '';
> -      in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
> +        crossFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "--cross-file=${crossFile}" ];
> +      in crossFlags ++ explicitFlags;

End of misindented code.
