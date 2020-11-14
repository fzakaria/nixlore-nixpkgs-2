From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sat, 14 Nov 2020 20:41:02 +0000
Message-ID: <98915.rc523460965@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc519162719@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc519162719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r523460965
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
> @@ -56,4 +57,9 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3;
>      platforms = platforms.all;
>    };
> -}
> +} // stdenv.lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +  # python-config from build Python gives incorrect values when cross-compiling.

It occurs for all samba packages that use Python: `ldb`, `talloc`, `tdb`, `tevent`, `samba` and possibly `ntdb` (it fails for other reasons that I haven't looked into). Is that enough to justify a hook?
