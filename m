From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.doc: build offline documentation
Date: Thu, 25 May 2023 06:55:56 +0000
Message-ID: <230533.rc1205074291@nixpkgs.nixlore.dev>
In-Reply-To: <230533.patch.6ca790941415@nixpkgs.nixlore.dev>
References: <230533@nixpkgs.nixlore.dev> <230533.patch.6ca790941415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230533#discussion_r1205074291
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -513,7 +514,24 @@ in with passthru; stdenv.mkDerivation {
> [...]
> +      sphinxRoot = "Doc";
> +
> +      postInstallSphinx = ''
> +        mv $out/share/doc/* $out/share/doc/python${pythonVersion}-${version}
> +      '';
> +
> +      nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [ sphinxHook python_docs_theme ];
> +    };

Hmmm, I don't think I've seen other packages having a doc passthru attributes. Usually, the doc is placed in the `$doc` output instead. I think it would be less confusing to use a [multiple outputs derivation](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-)
