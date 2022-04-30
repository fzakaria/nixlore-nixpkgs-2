From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sat, 30 Apr 2022 11:38:14 +0000
Message-ID: <167249.rc862346249@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r862346249
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,124 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users.users = mkIf (cfg.user == "whoogle-search") {
> +      whoogle-search = {
> +        group = cfg.group;
> +        uid = config.ids.uids.whoogle-search;

As mentioned above you could try to replace the user with `DynamicUser`. Alternatively, set `isSystemUser` and avoid setting `uid` and `gid`.

See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for details and explanation.
