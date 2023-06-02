From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 2.3.0 -> 2.4.0
Date: Fri, 02 Jun 2023 06:36:58 +0000
Message-ID: <235249.rc1213980955@nixpkgs.nixlore.dev>
In-Reply-To: <235249.rc1212321855@nixpkgs.nixlore.dev>
References: <235249@nixpkgs.nixlore.dev> <235249.rc1212321855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235249#discussion_r1213980955
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -35,7 +35,7 @@ let
>  
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "sha256-wnnoyaO1QndAYrqmYu1fO6OJrP1NQs8IX4uh37dVntY=";
> +    outputHash = "sha256-ZGWTK665wIX/Biz4JDrbaU4EZNqT7Q8o6DSpziUd/SM=";
>    };
>  in
>  stdenv.mkDerivation {

Thanks for letting me know about finatAttrs. I've updated my other package, but here it seems to not bring any advantage. The only place, where it would have sense is overriding `version` attribute, but after doing that, one would have to update two hashes, one of which is in private `deps` derivation. Therefore, there would be no way to update it by overriding.

It might be possible to refactor the code to make overriding easier, but given that there is an ongoing effort in #235058 to refactor build support for gradle-built packages, this refactoring would need to be changed after/if that PR is merged. Therefore, I'd wait with changes after #235058 is either finalized or abandoned.
