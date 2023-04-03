From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: add support for postgresql
Date: Mon, 03 Apr 2023 16:53:46 +0000
Message-ID: <224495.rc1156216764@nixpkgs.nixlore.dev>
In-Reply-To: <224495.patch.d9c613d746e0@nixpkgs.nixlore.dev>
References: <224495@nixpkgs.nixlore.dev> <224495.patch.d9c613d746e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224495#discussion_r1156216764
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -87,7 +96,8 @@ let
>  
>        ## Database settings
>        $wgDBtype = "${cfg.database.type}";
> -      $wgDBserver = "${cfg.database.host}:${if cfg.database.socket != null then cfg.database.socket else toString cfg.database.port}";
> +      $wgDBserver = "${dbAddr}";
> +      $wgDBport = "${toString cfg.database.port}";

With postgresql this field is always mandatory and ignored for mysql: https://www.mediawiki.org/wiki/Manual:$wgDBport
