From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 14:41:07 +0000
Message-ID: <142950.rc736618245@nixpkgs.nixlore.dev>
In-Reply-To: <142950.rc736464528@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.rc736464528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736618245
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mirage-crypto-rng
> +    pecu
> +    prettym
> +    ptime
> +    rosetta
> +    rresult
> +    unstrctrd
> +    uutf

> You can read the `META` file or ask `ocamlfind` to read it for you.

I take the `META` file is the one generated after building, like: `./result/lib/ocaml/4.12.0/site-lib/rosetta/META`.
How will I know what has to be propagated?
For example:
```
$ cat ./result/lib/ocaml/4.12.0/site-lib/unstrctrd/META 
requires = "uutf"
package "parser" (
  requires = "angstrom unstrctrd"
)
```
Should all packages listed at `requires =` to be propagated?
What should be propagated here?
What about these inner packages?
