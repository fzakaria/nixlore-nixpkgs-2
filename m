From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Wed, 03 Jun 2020 16:54:10 +0000
Message-ID: <89324.rc434715692@nixpkgs.nixlore.dev>
In-Reply-To: <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev> <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#discussion_r434715692
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libgme/default.nix b/pkgs/development/libraries/audio/libgme/default.nix
> @@ -21,4 +21,12 @@ in stdenv.mkDerivation {
> [...]
>    buildInputs = [ cmake ];
> +
> +  # It used to reference it, in the past, but thanks to the postFixup hook, now
> +  # it doesn't.
> +  disallowedReferences = [ stdenv.cc.cc ];
> +
> +  postFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/lib/libgme.so)"

Not sure this will work correctly when cross-compiling, as it won't automatically use the build-platform `removeReferencesTo` — instead, it should be placed in `nativeBuildInputs` and used via PATH lookup.
