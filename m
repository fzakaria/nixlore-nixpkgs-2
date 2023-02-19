From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 15:37:41 +0000
Message-ID: <216051.rc1111263356@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111251651@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111251651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111263356
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24077,31 +24045,131 @@ with pkgs;
> [...]
> +    spec = { inherit asdf pkg; faslExt = "fasl"; };
> +  };
> +
> +  sbcl_2_1_2 = let
> +    pkg = callPackage ../development/compilers/sbcl/2.x.nix { version = "2.1.2"; };
> +  in makeLisp {
> +    spec = { inherit asdf pkg; faslExt = "fasl"; };
> +  };

Well, keeping them, then rechecking after updating Quicklisp within the new format is a reasonable choice
