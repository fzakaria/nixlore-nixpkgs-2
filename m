From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 23:50:09 +0000
Message-ID: <93365.rc457754446@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456786986@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456786986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457754446
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +let
> +  # At the moment, there is no way to write TOML given a attrset
> +  # so the solution here is to allow a custom TOML file to be provided.
> +  # The pkg includes a sensible TOML file for those that don't specify one.
> +  config = if builtins.stringLength spacevim_toml == 0 then
> +    "${builtins.readFile ./init.toml}"
> +  else
> +    spacevim_toml;

Done in latest rebase
