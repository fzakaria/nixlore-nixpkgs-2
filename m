From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 19:20:06 +0000
Message-ID: <188389.c1258505880@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1258505880
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `git` package, divergences are:

* propagatedBuildInputs:
  - [duff](https://github.com/NixOS/nixpkgs/blob/3da945c4e59b832d39fbbee8ba433b2aa0c701eb/pkgs/development/ocaml-modules/git/default.nix#L29) does [not exist in OPAM file](https://github.com/ocaml/opam-repository/blob/master/packages/git/git.3.9.1/opam)

* checkInputs:
   - is missing: [cmdliner](https://github.com/ocaml/opam-repository/blob/master/packages/git/git.3.9.1/opam#L45)
   - has in excess: [`mtime`, `tls`](https://github.com/NixOS/nixpkgs/blob/3da945c4e59b832d39fbbee8ba433b2aa0c701eb/pkgs/development/ocaml-modules/git/default.nix#L34) (which is not listed at OPAM file)
     - Maybe some other package is missing to propagate this? (Needs check.)
