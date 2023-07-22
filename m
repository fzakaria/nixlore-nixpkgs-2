From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Sat, 22 Jul 2023 08:18:47 +0000
Message-ID: <212430.rc1271266866@nixpkgs.nixlore.dev>
In-Reply-To: <212430.rc1270913928@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.rc1270913928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1271266866
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -926,7 +917,7 @@ in {
>              (i: v: ''
>                ${occ}/bin/nextcloud-occ config:system:set trusted_domains \
>                  ${toString i} --value="${toString v}"
> -            '') ([ cfg.hostName ] ++ cfg.config.extraTrustedDomains));
> +            '') ([ cfg.hostName ] ++ cfg.extraOptions.trusted_domains));

I would like not to touch in this PR before it's getting too complicated and taking too long to review
