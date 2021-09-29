From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 15:48:29 +0000
Message-ID: <139858.rc718656680@nixpkgs.nixlore.dev>
In-Reply-To: <139858.rc718413823@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.rc718413823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718656680
X-GitHub-Login: AndersonTorres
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

The patch says it is made specifically for code-coverage. I prefer to follow the format of the other expressions here.
