From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 13:02:01 +0000
Message-ID: <142950.rc736513948@nixpkgs.nixlore.dev>
In-Reply-To: <142950.rc736461842@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.rc736461842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736513948
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "mrmime";
> +    rev = "v${version}";
> +    sha256 = "05s5kpj6dbydwqrvwb0a7bf6cjan5gfvl3p24kqaxwcpg1snrf8i";
> +  };

Do you install `findlib` globally on your host? How do you load local package (mrmime) and findlib simultaneously for testing? What is your method of testing? Are you using flakes?

What I do:
I'm using flakes. I test packages directly at `~/git/nixpkgs/` running `nix build/log .#ocamlPackages.package_name`.
If I install `ocamlfind` (ocamlPackages.findlib) globally and run `ocamlfind list` it won't list the package I'm attempting to test.
I don't use Opam because I take Nix as replacement for Opam but with sandboxing.

Any suggestion?
