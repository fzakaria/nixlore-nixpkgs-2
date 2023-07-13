From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 13 Jul 2023 13:51:18 +0000
Message-ID: <243050.rc1262594701@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261060888@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261060888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1262594701
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [ ltmanageKeysCli ];
> +
> +    systemd.tmpfiles.rules = lib.mkIf (cfg.dataDir != "/var/lib/libretranslate") [
> +      "d '${cfg.dataDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.dataDir}' 0750 ${cfg.user} ${cfg.group} - -"

This line automatically corrects permissions to folder if they have been changed.
