From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: Patch tests to unbreak on aarch64
Date: Fri, 08 Jul 2022 06:42:31 +0000
Message-ID: <180605.rc916509255@nixpkgs.nixlore.dev>
In-Reply-To: <180605.rc916492024@nixpkgs.nixlore.dev>
References: <180605@nixpkgs.nixlore.dev> <180605.rc916492024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180605#discussion_r916509255
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/starlark/default.nix b/pkgs/development/interpreters/starlark/default.nix
> @@ -12,10 +12,18 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-lgL5o3MQfZekZ++BNESwV0LeoTxwEZfziQAe99zm4RY=";
>  
> +  patches = [
> +    # Fix floating point imprecision issue in the test suite.
> +    # https://github.com/google/starlark-go/pull/409
> +    (fetchpatch {
> +      url = "https://github.com/google/starlark-go/pull/409.patch";

~~It's not committed.~~
~~So we wait...~~
You mean, use URL "https://github.com/google/starlark-go/commit/be6ed3bfcc376e5bf6fe2257ae89ddfb00d14e2c.patch" instead of `[...]/409.patch`, right?
