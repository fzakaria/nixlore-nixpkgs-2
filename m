From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Mon, 01 Nov 2021 15:28:55 +0000
Message-ID: <144118.rc740303104@nixpkgs.nixlore.dev>
In-Reply-To: <144118.patch.db3cf50b8fbf@nixpkgs.nixlore.dev>
References: <144118@nixpkgs.nixlore.dev> <144118.patch.db3cf50b8fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118#discussion_r740303104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -375,7 +385,9 @@ in
>          path = [ data.package ];
>          restartTriggers = [ config.environment.etc."tinc/${network}/tinc.conf".source ];
>          serviceConfig = {
> -          Type = "simple";
> +          Type = if data.notify then "notify" else "simple";
> +          NotifyAccess = "all";
> +          PIDFile = "/run/tinc.${network}.pid";

Shouldn't be this under /run/tinc/... ? Also this seems unrelated to me.
