From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Fri, 16 Jun 2023 11:28:42 +0000
Message-ID: <237915.rc1232126328@nixpkgs.nixlore.dev>
In-Reply-To: <237915.rc1231720992@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.rc1231720992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1232126328
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,77 @@
> [...]
> +    ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
>  
>    nativeCheckInputs = [
> -    glibcLocales
> +    hatch
> +    ruff
> +    black
> +    mypy

You are right, Only `black` is used in `tests/test_toplevel.py`
