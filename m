From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:46:40 +0000
Message-ID: <244941.rc1272738526@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272679558@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272679558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272738526
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> -      jq '{production:del(.[]|nulls)|del(.[][]?|nulls)}' \
> -        < ${settingsFormat.generate "hedgedoc-ugly.json" cfg.settings} \
> -        > $out
> -    '';
> +  settingsFormat = pkgs.formats.json { };
>  in
>  {
> +  meta.maintainers = with maintainers; [ h7x4 ];

Not entirely sure what you meant by "everything doesn't make sense", but sure, I'll add you as maintainer.
