From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 19:50:32 +0000
Message-ID: <139858.rc718835294@nixpkgs.nixlore.dev>
In-Reply-To: <139858.rc718413823@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.rc718413823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718835294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -1,96 +1,131 @@
> [...]
> +    # Fixes stability issues with 00-repl-server.test
>      (fetchpatch {
> -      # Fixes stability issues with 00-repl-server.test
>        url = "https://git.savannah.gnu.org/cgit/guile.git/patch/?id=2fbde7f02adb8c6585e9baf6e293ee49cd23d4c4";
>        sha256 = "0p6c1lmw1iniq03z7x5m65kg3lq543kgvdb4nrxsaxjqf3zhl77v";
> +    })] ++
> +  (lib.optional (coverageAnalysis != null) ./gcov-file-name.patch)
> +  ++ lib.optionals stdenv.isDarwin [

Did you test if the patch even applies? If we add it unconditionally we don't need to check that.
