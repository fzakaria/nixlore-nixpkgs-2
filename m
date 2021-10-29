From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Fri, 29 Oct 2021 00:46:48 +0000
Message-ID: <142891.rc738863561@nixpkgs.nixlore.dev>
In-Reply-To: <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r738863561
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,71 @@
> [...]
> +let
> +  cfg = config.services.xmrig;
> +
> +  json = pkgs.formats.json { };
> +  configFile = json.generate "config.json" cfg.settings;
> +in
> +
> +with lib;

inherit what you will use from lib in the let expression instead of `with lib;`
