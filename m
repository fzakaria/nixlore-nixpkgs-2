From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 11:25:29 +0000
Message-ID: <139858.rc718412165@nixpkgs.nixlore.dev>
In-Reply-To: <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718412165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,142 @@
> [...]
> +  });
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
