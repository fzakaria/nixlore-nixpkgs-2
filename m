From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstats: migrate to python3
Date: Fri, 23 Dec 2022 22:57:54 +0000
Message-ID: <207479.rc1056681962@nixpkgs.nixlore.dev>
In-Reply-To: <207479.patch.c88357104206@nixpkgs.nixlore.dev>
References: <207479@nixpkgs.nixlore.dev> <207479.patch.c88357104206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207479#discussion_r1056681962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstats/default.nix b/pkgs/applications/version-management/gitstats/default.nix
> @@ -12,9 +22,19 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ perl ];
> +  patches = [
> +    # make gitstats compatible with python3
> +    # https://github.com/hoxu/gitstats/pull/105
> +    (fetchpatch {
> +      name = "convert-gitstats-to-use-python3.patch";
> +      url = "https://github.com/hoxu/gitstats/commit/ca415668ce6b739ca9fefba6acd29c63b89f4211.patch";
> +      sha256 = "sha256-sgjoj8eQ5CxQBffmhqymsmXb8peuaSbfFoWciLK3LOo=";

```suggestion
      hash = "sha256-sgjoj8eQ5CxQBffmhqymsmXb8peuaSbfFoWciLK3LOo=";
```
