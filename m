From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_text: remove at 0.8
Date: Sun, 17 Oct 2021 21:06:42 +0000
Message-ID: <142025.rc730476755@nixpkgs.nixlore.dev>
In-Reply-To: <142025.patch.e4a911d3a59b@nixpkgs.nixlore.dev>
References: <142025@nixpkgs.nixlore.dev> <142025.patch.e4a911d3a59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142025#discussion_r730476755
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-text/default.nix b/pkgs/development/ocaml-modules/ocaml-text/default.nix
> @@ -1,25 +0,0 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/vbmithr/ocaml-text/archive/${version}.tar.gz";
> -    sha256 = "11jamdfn5s19a0yvl012q1xvdk1grkp4rkrn819imqrvdplqkn1y";
> -  };
> -
> -  buildInputs = [ ocaml findlib ocamlbuild ncurses libiconv ];
> -
> -  configurePhase = "iconv_prefix=${libiconv} ocaml setup.ml -configure";

I think it can be fixed by adding the missing pre/post hooks here. But I don't object to the package being removed.
