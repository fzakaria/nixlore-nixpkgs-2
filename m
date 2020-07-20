From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 09:21:30 +0000
Message-ID: <93365.rc457212595@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456786781@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456786781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457212595
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SpaceVim";
> +    repo = "SpaceVim";
> +    rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";
> +    sha256 = "141fl5g6i2h72dk5121v3mc0bwb812hd8qa5qw83jyz9q20jcsgn";
> +  };
> +
> +  buildInputs = [ vim-customized makeWrapper ];

Now that I think of it, `vim-customized` should probably be in `nativeBuildInputs` as well.

>  Happy to make the change but also willing to learn.

In `nativeBuildInputs` are all dependencies that are used *during* the derivation's build. When performing a cross-build, this is needed to make sure that only packages for the host's architecture are used for the build while all runtime dependencies (e.g. libraries in `buildInputs`) are built against the target's architecture.

A more detailed explanation is in the link I posted above (https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies).
