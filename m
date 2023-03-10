From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 17:09:23 +0000
Message-ID: <218870.rc1132635885@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.653ba458347e@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.653ba458347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132635885
X-GitHub-Login: 7c6f434c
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

What exactly is happening there that _Lisp_ deps need to be corrected?
