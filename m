From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 17:31:47 +0000
Message-ID: <218870.rc1132656361@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1132635885@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1132635885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132656361
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
> @@ -0,0 +1,209 @@
> [...]
> +    cl-libxml2 = super.cl-libxml2.overrideLispAttrs (o: {
> +      nativeLibs = [ pkgs.libxml2 ];
> +    });
> +    cl-readline = super.cl-readline.overrideLispAttrs (o: {
> +      nativeLibs = [ pkgs.readline ];
> +    });
> +    md5 = super.md5.overrideLispAttrs (o: {
> +      lispLibs = [ super.flexi-streams ];

Fixes build on non-SBCL

`md5` uses `sb-rotate-byte` on SBCL and uses `flexi-streams` on other implementations. I guess Quicklisp is built using SBCL and that's why the dependency is missing.
