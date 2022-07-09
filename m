From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmd: enable on darwin
Date: Sat, 09 Jul 2022 15:32:38 +0000
Message-ID: <180855.rc917279876@nixpkgs.nixlore.dev>
In-Reply-To: <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
References: <180855@nixpkgs.nixlore.dev> <180855.patch.efa78245a3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180855#discussion_r917279876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmd/default.nix b/pkgs/development/libraries/libmd/default.nix
> @@ -1,14 +1,26 @@
> [...]
> +    ];
>      sha256 = "sha256-9RySEELjS+3e3tS3VVdlZVnPWx8kSAM7TB7sEcB+Uw8=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [
> +    # Drop aliases for SHA384 functions, because such aliases are not supported on Darwin.
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/8332f5dbcaf05a02bc31fbd4ccf735e7d5c9a5b0/devel/libmd/files/patch-symbol-alias.diff";

GitHub URL makes it easier to visit the repo:

```suggestion
      url = "https://github.com/macports/macports-ports/raw/8332f5dbcaf05a02bc31fbd4ccf735e7d5c9a5b0/devel/libmd/files/patch-symbol-alias.diff";
```
