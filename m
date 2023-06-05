From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Mon, 05 Jun 2023 08:31:56 +0000
Message-ID: <235990.rc1217720066@nixpkgs.nixlore.dev>
In-Reply-To: <235990.patch.42b5817e6b94@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.patch.42b5817e6b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1217720066
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -266,6 +266,11 @@ let
>        } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
>          gcc.abi = "elfv2";
>        };
> +    } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {

It doesn't make sense for `isStatic` to be set on Linux and Darwin but not other operating systems.

```suggestion
    } // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
```
