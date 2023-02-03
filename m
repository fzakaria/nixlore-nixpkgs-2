From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:33:32 +0000
Message-ID: <213832.rc1095258404@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.7ff1dcdf744a@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.7ff1dcdf744a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095258404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ocamlbuild findlib ocaml ];
> +  buildInputs = [ ncurses num ];
> +  propagatedBuildInputs = [ zarith ];
> +
> +  installFlags = "INSTALL_DIR=$(out)";
> +
> +  preInstall = "mkdir -p $OCAMLFIND_DESTDIR";
> +  postInstall = "wrapProgram $out/bin/lem --set LEMLIB $out/share/lem/library";

Also use multiline string here, even if it's just a single line.
