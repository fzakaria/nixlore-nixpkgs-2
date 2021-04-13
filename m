From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 19:26:44 +0000
Message-ID: <119356.rc612718401@nixpkgs.nixlore.dev>
In-Reply-To: <119356.rc612693772@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev> <119356.rc612693772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#discussion_r612718401
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -1,146 +1,91 @@
> [...]
> -, libgit2
> -, libiconv
> -, xkb-switch
> -, fzf
> -, skim
> -, stylish-haskell
> +, fetchurl
> +, stdenv

Yeah, I wasn't sure about this one. I put it there because it's included to get access to functions like `mkDerivation` and `isDarwin`. I'll move it below `lib` at the top.
