From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Thu, 02 Jun 2022 08:02:10 +0000
Message-ID: <171280.rc887680420@nixpkgs.nixlore.dev>
In-Reply-To: <171280.patch.814027378bcd@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev> <171280.patch.814027378bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#discussion_r887680420
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -25,6 +25,8 @@ python3Packages.buildPythonApplication rec {
>    checkPhase = ''
>      mypy --disallow-untyped-defs \
>            --no-implicit-optional \
> +          --pretty \
> +          --no-color-output \

I disabled the color output because for some reason the ansi color codes are broken:
```
Success: no issues found in 6 source files(B
```
With this change, the `(B` is not printed anymore.
