From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 25 Apr 2022 16:25:34 +0000
Message-ID: <165484.rc857812798@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc857802596@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc857802596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r857812798
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "brouberol";
> +    repo = "contexttimer";
> +    rev = "v${version}";
> +    sha256 = "sha256-pGgJNp+N41c7onDOv9t+iV5JJsXDIFtGMkbyoAyASQE=";
> +  };
> +
> +  patches = [ ./fix-print-and-import.patch ];

The patch wasn't able to be done, throwing:
```
error: builder for '/nix/store/w4csk8fi7szicqxfnrkfg79pdq25y9p6-python3.9-contexttimer-0.3.3.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_timer.py
       > patching sources
       > applying patch /nix/store/xl8mpfzrw65lril7xnim4gpp7hgksi4c-dd65871f3f25a523a47a74f2f5306c57048592b0.patch
       > patching file contexttimer/__init__.py
       > Hunk #2 FAILED at 115.
       > 1 out of 2 hunks FAILED -- saving rejects to file contexttimer/__init__.py.rej
       > patching file tests/test_timer.py
       > Hunk #2 FAILED at 34.
       > 1 out of 2 hunks FAILED -- saving rejects to file tests/test_timer.py.rej
       For full logs, run 'nix log /nix/store/w4csk8fi7szicqxfnrkfg79pdq25y9p6-python3.9-contexttimer-0.3.3.drv'.
       ```
