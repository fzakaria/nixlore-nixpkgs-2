From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Fri, 18 Dec 2020 00:39:20 +0000
Message-ID: <107057.rc545497835@nixpkgs.nixlore.dev>
In-Reply-To: <107057.rc545047339@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.rc545047339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545497835
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1xy5387szfw0bp8dr7d4z33wd4xva7q219rvz8gc0vvv1vsy73va";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    ncurses # for tput
> +    neovim

It causes a rebuild because the full path to neovim is hard coded into the shell script (the shell script accepts `$NVIM` to override the neovim executable at runtime and I set the full path in `preBuild` hook. I could also leave the default value at "nvim" and add the neovim derivation to the `buildInputs`)
