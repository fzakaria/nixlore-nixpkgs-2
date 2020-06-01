From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Mon, 01 Jun 2020 19:56:42 +0000
Message-ID: <89324.rc433455881@nixpkgs.nixlore.dev>
In-Reply-To: <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev> <89324.patch.cf657dc584e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#discussion_r433455881
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libgme/default.nix b/pkgs/development/libraries/audio/libgme/default.nix
> @@ -21,4 +21,12 @@ in stdenv.mkDerivation {
> [...]
> +
> +  # It used to reference it, in the past, but thanks to the postFixup hook, now
> +  # it doesn't
> +  disallowedReferences = [ gcc-unwrapped ];
> +
> +  postFixup = ''
> +    sed -i 's,${gcc-unwrapped},/gcc,g' "$(readlink -f $out/lib/libgme.so)"
> +  '';

maybe removeReferencesTo would be more adapted here. Using sed on binary files looks strange.
