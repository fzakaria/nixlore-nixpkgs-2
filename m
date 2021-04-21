From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:31:48 +0000
Message-ID: <120009.rc617358294@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617113029@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617113029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617358294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +, boolean-py
> +, license-expression
> +, extractcode-7z
> +, extractcode-libarchive
> +, typecode-libmagic
> +}:
> +let
> +  bitarray' = bitarray.overridePythonAttrs ({ ... }: rec {

Overrides are not allowed within `pythonPackages`. Is this ever used in a way other than the command line tool? If not, you should move it to `pkgs/tools/...` and use `buildPythonApplication`.
