From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 12:08:06 +0000
Message-ID: <236295.rc1229500725@nixpkgs.nixlore.dev>
In-Reply-To: <236295.rc1227903824@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.rc1227903824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1229500725
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -71,6 +85,10 @@ in
>  
>    config =
>      lib.mkIf cfg.enable {
> +      warnings = lib.optional (cfg.settings.federation.enabled) ''

so the idea if I understand correctly is to backport this visible = false and to remove it completly on unstable.
