From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Fri, 02 Jul 2021 09:33:08 +0000
Message-ID: <110837.rc662878667@nixpkgs.nixlore.dev>
In-Reply-To: <110837.rc662839768@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev> <110837.rc662839768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r662878667
X-GitHub-Login: rvolosatovs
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

We could potentially extract this into another PR if there are concerns, I did manage to run this on m1 mac earlier without issues, and I rely on lua heavily for configuration. I'd guess that should mean it works?
