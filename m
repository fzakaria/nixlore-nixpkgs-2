From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 09:23:13 +0000
Message-ID: <93365.rc457213919@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456786986@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456786986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457213919
X-GitHub-Login: Ma27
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

Is there any reason against converting `init.toml` into a Nix attr-set? Then you can merge it together with another attr-set using `lib.recursiveUpdate`.

In the end you'd only have to render a single attr-set to `toml`. Sth. like this seem to be implemented in `nixos/modules/virtualisation/containers.nix` already.
