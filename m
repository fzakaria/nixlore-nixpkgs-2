From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 01:05:41 +0000
Message-ID: <213222.rc1090097836@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.525b19b1f131@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.525b19b1f131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090097836
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [ zarith ];
> +
> +  installFlags = "INSTALL_DIR=$(out)";
> +
> +  preInstall = "mkdir -p $OCAMLFIND_DESTDIR";
> +  postInstall = ''
> +    mv $out/bin/lem $out/bin/.lem_wrapped
> +    makeWrapper $out/bin/.lem_wrapped $out/bin/lem --set LEMLIB $out/share/lem/library

Use `wrapProgram` in stead of `makeWrapper`, which automatically handles creating `.foo-wrapped`.
