From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Fri, 02 Jul 2021 10:09:03 +0000
Message-ID: <110837.rc662900425@nixpkgs.nixlore.dev>
In-Reply-To: <110837.rc662839768@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev> <110837.rc662839768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r662900425
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27444,10 +27444,7 @@ in
>    wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
>    wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
>    neovim-unwrapped = callPackage ../applications/editors/neovim {
> -    lua =
> -      # neovim doesn't work with luajit on aarch64: https://github.com/neovim/neovim/issues/7879
> -      if stdenv.isAarch64 then lua5_1 else
> -      luajit;
> +    lua = luajit;

Ah, if you've tested it then that should be fine.  I just wanted to make sure that you didn't remove the override just because the neovim bug has been closed.
