From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 10 Mar 2023 17:07:57 +0000
Message-ID: <218870.rc1132634597@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.653ba458347e@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.653ba458347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1132634597
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
> @@ -0,0 +1,209 @@
> [...]
> +
> +let
> +
> +  # FIXME: automatically add nativeLibs based on conditions signalled
> +
> +  overrides = (self: super: {
> +    cl_plus_ssl = super.cl_plus_ssl.overrideLispAttrs (o: {
> +      nativeLibs = [ pkgs.openssl ];

Is the new version OK with OpenSSL 3.0 already?
