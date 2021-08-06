From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:38:21 +0000
Message-ID: <132856.rc683984611@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683984611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,129 @@
> [...]
> +    });
> +
> +  # Explicitly link against libgcc_s, to work around the infamous
> +  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
> +
> +  # don't have "libgcc_s.so.1" on darwin
> +  LDFLAGS = lib.optionalString
> +    (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";

```suggestion
  LDFLAGS = lib.optionalString (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";
```
