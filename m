From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 11:25:18 +0000
Message-ID: <139858.rc718412047@nixpkgs.nixlore.dev>
In-Reply-To: <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.patch.4e7399a3e529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718412047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,142 @@
> [...]
> +    "--with-libreadline-prefix=${readline.dev}"
> +  ]
> +  ++ lib.optionals stdenv.isSunOS [
> +    # Make sure the right <gmp.h> is found, and not the incompatible
> +    # /usr/include/mp.h from OpenSolaris.  See
> +    # <https://lists.gnu.org/archive/html/hydra-users/2012-08/msg00000.html>
> +    # for details.
> +    "--with-libgmp-prefix=${gmp.dev}"

```suggestion
    "--with-libreadline-prefix=${lib.getDev readline}"
  ] ++ lib.optionals stdenv.isSunOS [
    # Make sure the right <gmp.h> is found, and not the incompatible
    # /usr/include/mp.h from OpenSolaris.  See
    # <https://lists.gnu.org/archive/html/hydra-users/2012-08/msg00000.html>
    # for details.
    "--with-libgmp-prefix=${lib.getDev gmp}"
```
