From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antlr4_13: init at 4.13.0 and set as default
Date: Sun, 03 Sep 2023 13:17:00 +0000
Message-ID: <238543.rc1314254366@nixpkgs.nixlore.dev>
In-Reply-To: <238543.rc1308392286@nixpkgs.nixlore.dev>
References: <238543@nixpkgs.nixlore.dev> <238543.rc1308392286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238543#discussion_r1314254366
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
> @@ -1,16 +1,24 @@
> [...]
>  
>    sourceRoot = "source/runtime/Python3";
>  
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
>    # in 4.9, test was renamed to tests

> But it can (and is) used with other versions of antlr, see `pkgs/servers/baserow/default.nix` for example.

I see, than in that case, let's write this detail in the comment, something like:

```suggestion
  # We use an asterisk because this expression is used also for old antlr
  # versions, where there the tests directory is `tests` and not `test`. See
  # e.g in package `baserow`.
```
