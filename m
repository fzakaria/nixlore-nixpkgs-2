From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: python wasmer-compiler
Date: Fri, 27 Aug 2021 06:15:33 +0000
Message-ID: <127440.rc697179304@nixpkgs.nixlore.dev>
In-Reply-To: <127440.patch.9140b81b0fae@nixpkgs.nixlore.dev>
References: <127440@nixpkgs.nixlore.dev> <127440.patch.9140b81b0fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127440#discussion_r697179304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix b/pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    doCheck = false;
> +  };
> +
> +in buildPythonPackage rec {
> +  inherit pname version src meta;
> +
> +  preConfigure = ''
> +    cd packages/any-compiler-cranelift/

> A special wasmer-$(version)-py3-none-any wheel is built as a fallback. The wasmer libray will be installable, but it will raise an ImportError exception saying that “Wasmer is not available on this system”.

Probably the wrong library.
