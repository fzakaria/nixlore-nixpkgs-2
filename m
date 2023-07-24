From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 19:43:51 +0000
Message-ID: <244941.rc1272679558@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272679558
X-GitHub-Login: SuperSandro2000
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

```suggestion
  meta.maintainers = with maintainers; [ SuperSandro2000 h7x4 ];
```
see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/hedgedoc/default.nix#L81 , everything doesn't make sense
