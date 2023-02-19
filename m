From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 15:28:51 +0000
Message-ID: <216051.rc1111261605@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111250685@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111250685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111261605
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +  buildAsdf = { asdf, pkg, program, flags, faslExt }:
> +    stdenv.mkDerivation {
> +      inherit (asdf) pname version;
> +      dontUnpack = true;
> +      buildPhase = ''
> +        cp -v ${asdf}/lib/common-lisp/asdf/build/asdf.lisp asdf.lisp
> +        ${pkg}/bin/${program} ${flags} < <(echo '(compile-file "asdf.lisp")')

If we mostly use SBCL (not really cross friendly), and ECL (… quite limited cross-friendliness, I would say), maybe it does not matter.
