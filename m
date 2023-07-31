From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: init at 3.5.5
Date: Mon, 31 Jul 2023 08:31:34 +0000
Message-ID: <246317.rc1278958645@nixpkgs.nixlore.dev>
In-Reply-To: <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
References: <246317@nixpkgs.nixlore.dev> <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246317#discussion_r1278958645
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      comment = meta.description;
> +      desktopName = "HMCL";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  installPhase = let
> +    libpath = with xorg; lib.makeLibraryPath ([

We try to avoid using `with`. Even this is a valid `nix` statement, we try to avoid it.

There are several compelling reasons to avoid using a `with` statement.

Firstly, employing such a statement imports all the functions from `xorg` into your current scope. This can potentially cloud your code's clarity and lead to confusion.

Secondly, the `with` statement could interfere with your Language Server Protocol (LSP). Given that the entire `xorg` scope is imported, your LSP might struggle to pinpoint the sources of various functions, resulting in a poor development experience.

There are additional considerations regarding this topic that fall outside my expertise, but I encourage you to post this question on discourse for a more comprehensive discussion.

You can find a very good article about that on [nix.dev](https://nix.dev/recipes/best-practices#with-scopes).

There is also this RFC: https://github.com/r-burns/nixos-rfcs/blob/rfc-inherit-as-list/rfcs/0110-inherit-as-list.md
