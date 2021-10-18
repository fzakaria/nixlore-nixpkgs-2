From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.owncast: fix eval
Date: Mon, 18 Oct 2021 02:29:04 +0000
Message-ID: <142041.rc730530250@nixpkgs.nixlore.dev>
In-Reply-To: <142041.patch.f77f8941476a@nixpkgs.nixlore.dev>
References: <142041@nixpkgs.nixlore.dev> <142041.patch.f77f8941476a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142041#discussion_r730530250
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
> @@ -1,14 +1,14 @@
>  { system ? builtins.currentSystem, config ? { }
>  , pkgs ? import ../.. { inherit system config; } }:
>  
> -with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };
> +with import ../lib/testing-python.nix { inherit system; };
>  makeTest {
>    name = "owncast";
>    meta = with pkgs.stdenv.lib.maintainers; { maintainers = [ MayNiklas ]; };

```suggestion
  meta = with pkgs.lib.maintainers; { maintainers = [ MayNiklas ]; };
```
