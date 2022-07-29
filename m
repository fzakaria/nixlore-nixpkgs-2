From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:26:27 +0000
Message-ID: <170215.rc933329044@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.5d64ebd9366a@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.5d64ebd9366a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933329044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -28,6 +29,14 @@ stdenv.mkDerivation {
> [...]
> 
> +  # This patch is needed for IEEE-standard long doubles on
> +  # powerpc64; it does not apply cleanly to texinfo 5.x or
> +  # earlier.  It is merged upstream in texinfo 6.8.
> +  postPatch = lib.optionalString
> +    (with lib.strings; versionAtLeast version "6.0" && versionOlder version "6.8") ''
> +      patch -p1 -d gnulib < ${gnulib.passthru.longdouble-redirect-patch}
> +    '';

```suggestion
  postPatch = lib.optionalString (with lib.strings; versionAtLeast version "6.0" && versionOlder version "6.8") ''
    patch -p1 -d gnulib < ${gnulib.passthru.longdouble-redirect-patch}
  '';
```
