From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.41 -> 1.42
Date: Thu, 14 Sep 2023 11:59:59 +0000
Message-ID: <250222.rc1325842100@nixpkgs.nixlore.dev>
In-Reply-To: <250222.patch.0bb5211e807d@nixpkgs.nixlore.dev>
References: <250222@nixpkgs.nixlore.dev> <250222.patch.0bb5211e807d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250222#discussion_r1325842100
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman/default.nix b/pkgs/tools/networking/connman/connman/default.nix
> @@ -59,28 +59,21 @@ let inherit (lib) optionals; in
> [...]
> +    # dist tarball is broken, hence this patch as a workaround
> +    ./create-libppp-compat.h.patch
> +  ] ++ optionals stdenv.hostPlatform.isMusl [
>      # Fix Musl build by avoiding a Glibc-only API.
>      (fetchpatch {
>        url = "https://git.alpinelinux.org/aports/plain/community/connman/libresolv.patch?id=e393ea84386878cbde3cccadd36a30396e357d1e";
> -      sha256 = "1kg2nml7pdxc82h5hgsa3npvzdxy4d2jpz2f93pa97if868i8d43";
> +      hash = "sha256-7Q1bp8rD/gGVYUqnIXqjr9vypR8jlC926p3KYWl9kLw=";

This hash is just not correct:

```
% nix --extra-experimental-features nix-command hash to-sri --type sha256 1kg2nml7pdxc82h5hgsa3npvzdxy4d2jpz2f93pa97if868i8d43
sha256-gzQUkUEunqTuSE78K0Ujvre/rx1KP1igQKy3e2i14s0=
```

Fix in https://github.com/NixOS/nixpkgs/pull/255103.
