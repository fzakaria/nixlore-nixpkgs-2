From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: Patch tests to unbreak on aarch64
Date: Fri, 08 Jul 2022 06:44:56 +0000
Message-ID: <180605.rc916510531@nixpkgs.nixlore.dev>
In-Reply-To: <180605.rc916492024@nixpkgs.nixlore.dev>
References: <180605@nixpkgs.nixlore.dev> <180605.rc916492024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180605#discussion_r916510531
X-GitHub-Login: Mindavi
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

I mean, you can refer to patches by commit hash rather than pull request ID.

E.g. https://github.com/bdd/starlark-go/commit/be6ed3bfcc376e5bf6fe2257ae89ddfb00d14e2c.patch

If PR is updated for whatever reason it may break otherwise.
