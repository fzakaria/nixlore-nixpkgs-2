From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 20:15:19 +0000
Message-ID: <191733.rc973770162@nixpkgs.nixlore.dev>
In-Reply-To: <191733.rc973765095@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.rc973765095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973770162
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -222,4 +222,27 @@ rec {
> [...]
> +      endtry
> +      packadd dashboard-nvim-unique-for-tests-please-dont-use-opt
> +    '';
> +  };
> +
> +  run_nvim_with_opt_plug = runTest nvim_with_opt_plug ''
> +    export HOME=$TMPDIR
> +    ${nvim_with_opt_plug}/bin/nvim -i NONE -c 'Dashboard'  +quit! -e

The commands aren't working. Any ideas?
