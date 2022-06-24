From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zchaff: 2004.5.13 -> 2007.3.12, fix coqPackages.smtcoq
Date: Fri, 24 Jun 2022 07:28:53 +0000
Message-ID: <176321.rc905794486@nixpkgs.nixlore.dev>
In-Reply-To: <176321.patch.3de12b09872b@nixpkgs.nixlore.dev>
References: <176321@nixpkgs.nixlore.dev> <176321.patch.3de12b09872b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176321#discussion_r905794486
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/smtcoq/cvc4.nix b/pkgs/development/coq-modules/smtcoq/cvc4.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ gmp readline swig libantlr3c antlr3_4 boost jdk8 python3 ]
> +    ++ lib.optionals stdenv.isLinux [ cln ];
> +
> +  configureFlags = [
> +    "--enable-language-bindings=c,c++,java"

Are the java binding needed? IIUC they add a dependency to `jdk8`.
