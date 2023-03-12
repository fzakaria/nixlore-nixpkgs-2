From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Sun, 12 Mar 2023 22:35:21 +0000
Message-ID: <217707.rc1133334495@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1133334495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,894 @@
> [...]
> +      make -C $BSDSRCDIR/lib/libutil $makeFlags
> +      make -C $BSDSRCDIR/lib/libutil $makeFlags install
> +
> +      make -C $BSDSRCDIR/lib/librt $makeFlags
> +      make -C $BSDSRCDIR/lib/librt $makeFlags install
> +
> +      make -C $BSDSRCDIR/lib/libcrypt $makeFlags
> +      make -C $BSDSRCDIR/lib/libcrypt $makeFlags install

```suggestion
      for lib in libpthread libm libresolv librpcsvc i18n_module libutil librt libcrypt; do
        make -C $BSDSRCDIR/lib/$lib $makeFlags
        make -C $BSDSRCDIR/lib/$lib $makeFlags install
      done
```
