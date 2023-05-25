From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.doc: build offline documentation
Date: Thu, 25 May 2023 12:50:29 +0000
Message-ID: <230533.rc1205471927@nixpkgs.nixlore.dev>
In-Reply-To: <230533.rc1205074291@nixpkgs.nixlore.dev>
References: <230533@nixpkgs.nixlore.dev> <230533.rc1205074291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230533#discussion_r1205471927
X-GitHub-Login: KAction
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

Can't. It will  cause horrible recursion issues because sphinx is written (and has run-time dependency on Python). See https://github.com/NixOS/nixpkgs/pull/229569#issuecomment-1557529639 as another example of same issue -- jinja2 docs need sphinx, which needs jinja2 at runtime.
