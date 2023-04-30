From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosie: unstable-2020-01-11 -> 1.3.0
Date: Sun, 30 Apr 2023 10:05:44 +0000
Message-ID: <228953.rc1181202529@nixpkgs.nixlore.dev>
In-Reply-To: <228953.patch.56c915e4cb2f@nixpkgs.nixlore.dev>
References: <228953@nixpkgs.nixlore.dev> <228953.patch.56c915e4cb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228953#discussion_r1181202529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rosie/default.nix b/pkgs/tools/text/rosie/default.nix
> @@ -23,17 +23,31 @@ stdenv.mkDerivation rec {
> [...]
>      # Part of the same Makefile target which calls git to update submodules
>      ln -s src submodules/lua/include
> +    # ldconfig is irrelevant, disable it inside `make installforce`.
> +    sed -iE 's/ldconfig/echo skippin ldconfig/' Makefile
> +    sed -iE '/ld.so.conf.d/d' Makefile
> +  '';
> +
> +  preInstall = ''

```suggestion
  preInstall = lib.optionalString stdenv.isDarwin ''
```
