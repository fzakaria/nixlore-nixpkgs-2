From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.awscrt: 0.13.2 -> 0.13.3
Date: Sat, 12 Feb 2022 14:16:36 +0000
Message-ID: <159431.rc805165585@nixpkgs.nixlore.dev>
In-Reply-To: <159431.patch.fce5692a0537@nixpkgs.nixlore.dev>
References: <159431@nixpkgs.nixlore.dev> <159431.patch.fce5692a0537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159431#discussion_r805165585
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -1,30 +1,56 @@
> [...]
>    # Required to suppress -Werror
>    # https://github.com/NixOS/nixpkgs/issues/39687
> -  hardeningDisable = lib.optional stdenv.cc.isClang "strictoverflow";
> -
> -  nativeBuildInputs = [ cmake ] ++
> -    # gcc <10 is not supported, LLVM on darwin is just fine
> -    lib.optionals (!stdenv.isDarwin && stdenv.isAarch64) [ gcc10 perl ];
> +  hardeningDisable = lib.optional stdenv.cc.isClang [

See [this](https://github.com/NixOS/nixpkgs/blob/2f8c18fd4d5e3f5cfa96a378c3d64bdbc87a88b4/lib/lists.nix#L242-L270) for difference.

```suggestion
  hardeningDisable = lib.optionals stdenv.cc.isClang [
```
