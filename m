From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 21 Jul 2023 17:23:04 +0000
Message-ID: <212430.rc1270913928@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1270913928
X-GitHub-Login: Ma27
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

Is this still needed btw? I mean the whole `nextcloud-occ call`.
