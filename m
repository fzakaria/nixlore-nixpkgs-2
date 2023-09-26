From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Tue, 26 Sep 2023 18:30:12 +0000
Message-ID: <257473.rc1337626280@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1337626280
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -16,26 +18,42 @@
>    # https://github.com/NixOS/nixpkgs/pull/248207
>  , withRlwrap ? false
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +stdenvNoCC.mkDerivation (finalAttrs: rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Use `finalAttrs.myAttr` instead of `rec`, see:

https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
