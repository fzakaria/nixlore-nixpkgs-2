From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Thu, 09 Nov 2023 07:02:08 +0000
Message-ID: <248220.rc1387565808@nixpkgs.nixlore.dev>
In-Reply-To: <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1387565808
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -53,42 +53,155 @@ rec {
> [...]
> +
> +    ```nix
> +    final: prev: { # attributes }
> +    ```
> +
> +    where `prev` refers to the result of the original function to `final`, and `final` is the result of the composition of the overlay and the original function.
> +
> +    Applying an overlay is done with `extends`:

I think it'd be easier to read out of context of this file if we say `lib.extends` instead of `extends`:
```suggestion
    Applying an overlay is done with `lib.extends`:
```
(here and in the rest of the comment) 

The same way you're mentioning `lib.fix` below instead of just `fix` (although you're using `fix` not `lib.fix` in the code example..)

I'd suggest to also change the code examples to mention `lib.` for better readability, wdyt?
