From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 20:27:28 +0000
Message-ID: <191733.rc973771335@nixpkgs.nixlore.dev>
In-Reply-To: <191733.rc973765048@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.rc973765048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973771335
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -222,4 +222,27 @@ rec {
> [...]
> +        (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
> +      ];
> +    };
> +    configure.customRC = ''
> +      try
> +        Dashboard
> +      catch /^Vim\%((\a\+)\)\=:E492/
> +        echo "Dashboard not found"

Test fails on autoload or on failed lazyload, succeeds on successful lazyload.
