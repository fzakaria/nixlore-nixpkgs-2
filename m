From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:55:26 +0000
Message-ID: <244941.rc1272747052@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272674779@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272674779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272747052
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1018,58 +271,99 @@ in
> [...]
> +        cleanConfig = pkgs.runCommandLocal "hedgedoc-config.json"
> +          {
> +            nativeBuildInputs = [ pkgs.jq ];
> +          } ''
> +          jq '{production:del(.[]|nulls)|del(.[][]?|nulls)}' \
> +            < ${settingsFormat.generate "hedgedoc-ugly.json" cfg.settings} \
> +            > $out
> +        '';

The problematic options that gave rise to this in the first place were the SSL files, which AFAIK don't have a sensible default. But I see you've addressed that later on, so I'll leave this for now.

https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272739734
