From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 26 Oct 2020 20:38:17 +0000
Message-ID: <101265.rc512252985@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509613078@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509613078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r512252985
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,178 @@
> [...]
> +, nodejs
> +, neovim-unwrapped
> +, bundlerEnv
> +, ruby
> +, pythonPackages
> +, python3Packages
> +, writeText
> +, wrapNeovim2

Agreed. My proposition is to keep working on the neovim config generation and once I like and it's stable with all the features, we can start deprecating `wrapNeovim`. During the (potentially long) transition, we can't ask people to keep track of changes which is why having a compatibility-layer is good. But we still a new function to wrap neovim so I think it's fair to have it named `wrapNeovimXXXX`
