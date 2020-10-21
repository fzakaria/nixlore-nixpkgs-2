From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 21 Oct 2020 19:39:17 +0000
Message-ID: <101265.rc509616848@nixpkgs.nixlore.dev>
In-Reply-To: <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r509616848
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,178 @@
> [...]
> +      binPath = lib.makeBinPath (lib.optionals withRuby [ rubyEnv ] ++ lib.optionals withNodeJs [ nodejs ]);
> +
> +      # Mapping a boolean argument to a key that tells us whether to add or not to
> +      # add to nvim's 'embedded rc' this:
> +      #    let g:<key>_host_prog=$out/bin/nvim-<key>
> +      # Or this:
> +      #    let g:loaded_${prog}_provider=1
> +      # While the later tells nvim that this provider is not available

```suggestion
      # While the latter tells nvim that this provider is not available
```
