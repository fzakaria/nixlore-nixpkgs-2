From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Fri, 02 Jul 2021 08:33:51 +0000
Message-ID: <110837.rc662839768@nixpkgs.nixlore.dev>
In-Reply-To: <110837.patch.68a780e669e8@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev> <110837.patch.68a780e669e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r662839768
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

Have you verified that luajit now works on aarch64?  Reading through the neovim issue, there's still people running into this bug.  Apparently it might work on some unspecified master version of luajit, but I don't know if that version is already in nixpkgs.
