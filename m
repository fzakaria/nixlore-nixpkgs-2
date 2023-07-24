From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 19:39:02 +0000
Message-ID: <244941.rc1272674779@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272674779
X-GitHub-Login: SuperSandro2000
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

We can set defaults for free form settings in config which is a lot cleaner
