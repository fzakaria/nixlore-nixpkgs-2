From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smokeping: fix css and js symlink
Date: Wed, 05 Apr 2023 19:56:29 +0000
Message-ID: <219496.rc1158952178@nixpkgs.nixlore.dev>
In-Reply-To: <219496.rc1130011675@nixpkgs.nixlore.dev>
References: <219496@nixpkgs.nixlore.dev> <219496.rc1130011675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219496#discussion_r1158952178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -339,6 +339,10 @@ in
> [...]
>          rm -f ${smokepingHome}/cropper
>          ln -s ${cfg.package}/htdocs/cropper ${smokepingHome}/cropper
> +        rm -f ${smokepingHome}/css
> +        ln -s ${cfg.package}/htdocs/css ${smokepingHome}/css
> +        rm -f ${smokepingHome}/js
> +        ln -s ${cfg.package}/htdocs/js ${smokepingHome}/js
>          rm -f ${smokepingHome}/smokeping.fcgi
>          ln -s ${cgiHome} ${smokepingHome}/smokeping.fcgi

This is in the same style as the other commands in the surrounding context. @SuperSandro2000 feel free to open a followup PR to clean it up.
