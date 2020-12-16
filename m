From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Wed, 16 Dec 2020 21:40:59 +0000
Message-ID: <107057.rc544642640@nixpkgs.nixlore.dev>
In-Reply-To: <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r544642640
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "1xy5387szfw0bp8dr7d4z33wd4xva7q219rvz8gc0vvv1vsy73va";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    ncurses # for tput
> +    neovim
> +    procps # for nvim_get_proc() which uses ps(1)
> +    pandoc

AFAIU `pandoc` is used here to build your man-page. If that's the case, it should be in `nativeBuildInputs`. An explanation what this does (in contrast to `buildInputs`) can be found in the manual at https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies.
