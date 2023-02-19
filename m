From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 14:45:21 +0000
Message-ID: <216051.rc1111251146@nixpkgs.nixlore.dev>
In-Reply-To: <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111251146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +      # See dontUnpack in build-asdf-system
> +      src = null;
> +      pname = first.pkg.pname;
> +      version = "with-packages";
> +      lispLibs = packages clpkgs;
> +      systems = [];
> +    }).overrideAttrs(o: {
> +      nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

```suggestion
      nativeBuildInputs = [ makeBinaryWrapper ];
```
we probably need this for cross friendliness
