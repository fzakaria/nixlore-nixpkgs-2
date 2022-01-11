From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Split builtin packages into outputs
Date: Tue, 11 Jan 2022 20:58:49 +0000
Message-ID: <154649.rc782520566@nixpkgs.nixlore.dev>
In-Reply-To: <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
References: <154649@nixpkgs.nixlore.dev> <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154649#discussion_r782520566
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris2-modules/default.nix b/pkgs/development/idris2-modules/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  };
> +in {
> +  inherit idris2-no-deps builtin with-packages-no-deps;
> +
> +  with-packages = packages:
> +    with-packages-no-deps (packages ++ (with builtin; [ prelude base ]));
> +
> +  builtins = builtins.attrValues builtin;

This offers the list `builtins` with base contrib, etc.. and `builtin` which is a set `{ base= ...}`. Is this best?
