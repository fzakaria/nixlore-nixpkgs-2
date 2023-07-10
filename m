From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-history-search: init at unstable-23-03-08
Date: Mon, 10 Jul 2023 08:23:17 +0000
Message-ID: <242122.rc1257897701@nixpkgs.nixlore.dev>
In-Reply-To: <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
References: <242122@nixpkgs.nixlore.dev> <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242122#discussion_r1257897701
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-history-search/default.nix b/pkgs/shells/zsh/zsh-fzf-history-search/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "zsh-fzf-history-search";
> +    rev = "d1aae98ccd6ce153c97a5401d79fd36418cd2958";
> +    hash = "sha256-4Dp2ehZLO83NhdBOKV0BhYFIvieaZPqiZZZtxsXWRaQ=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ bash ];
> +  propagatedBuildInputs = [ fzf ];

```suggestion
```
Some shell plugins seem to leave external dependencies like fzf up to the user.
Otherwise, it should go to `buildInputs`.

e.g.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/shells/zsh/zsh-fzf-tab/default.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/shells/fish/plugins/fzf-fish.nix
