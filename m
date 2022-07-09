From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmd: enable on darwin
Date: Sat, 09 Jul 2022 15:31:41 +0000
Message-ID: <180855.rc917279789@nixpkgs.nixlore.dev>
In-Reply-To: <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
References: <180855@nixpkgs.nixlore.dev> <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180855#discussion_r917279789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmd/default.nix b/pkgs/development/libraries/libmd/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +  patches = lib.optionals stdenv.isDarwin [
> +    # Drop aliases for SHA384 functions, because such aliases are not supported on Darwin.
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/8332f5dbcaf05a02bc31fbd4ccf735e7d5c9a5b0/devel/libmd/files/patch-symbol-alias.diff";
> +      sha256 = "sha256-6dBObasIZCbWRb3Ief/U7r47Zr0w4TyIaUqT2QECCpw=";
> +    })
> +  ];
> +  patchFlags = [ "-p0" ];

It might be better to add `extraPrefix = "";` to `fetchpatch` to avoid issues when more patches are added in the future.
