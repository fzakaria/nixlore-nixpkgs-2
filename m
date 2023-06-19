From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lowdown: 1.0.1 -> 1.0.2
Date: Mon, 19 Jun 2023 22:01:59 +0000
Message-ID: <234389.rc1234512248@nixpkgs.nixlore.dev>
In-Reply-To: <234389.patch.e0057e72fc40@nixpkgs.nixlore.dev>
References: <234389@nixpkgs.nixlore.dev> <234389.patch.e0057e72fc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234389#discussion_r1234512248
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -44,20 +44,28 @@ stdenv.mkDerivation rec {
> [...]
> -    lib.optionalString (enableShared && stdenv.isDarwin) ''
> -      darwinDylib="$lib/lib/liblowdown.2.dylib"
> -      mv "$lib/lib/liblowdown.so.2" "$darwinDylib"
> +    # Check that soVersion is up to date even if we are not on darwin
> +    lib.optionalString (enableShared && !stdenv.isDarwin) ''
> +      set -x
> +      test -f $lib/lib/liblowdown.so.${soVersion}
> +      set +x

```suggestion
      test -f "$lib"/lib/liblowdown.so.${soVersion} || die "postInstall: The $lib/lib/liblowdown.so.${soVersion} does not exist"
```
