From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 03 May 2022 20:54:41 +0000
Message-ID: <167249.rc864253531@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc862346249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc862346249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r864253531
X-GitHub-Login: seberm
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

`DynamicUser` options seems to work well. I have removed the user and group creation. Thanks!
