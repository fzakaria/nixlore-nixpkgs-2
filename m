From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Wed, 12 May 2021 22:03:12 +0000
Message-ID: <121536.rc631430876@nixpkgs.nixlore.dev>
In-Reply-To: <121536.patch.20fa39fea70a@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev> <121536.patch.20fa39fea70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#discussion_r631430876
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
> @@ -11,6 +11,13 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "0km9d751jr6c5qy4af6ks7nv3xfn13iqi03wq59a1c73rnf0zinp";
>    };
>  
> +  postPatch = ''
> +    # Remove #[deny(warnings)] which is equivalent to -Werror in C.
> +    # Prevents build failures when upgrading rustc, which may give more warnings.
> +    substituteInPlace src/lib.rs \
> +      --replace "#[deny(warnings)]" ""

This should be:

```suggestion
      --replace "#![deny(warnings)]" ""
```
