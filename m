From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peering-manager: 1.7.4 -> 1.8.1
Date: Tue, 26 Sep 2023 10:55:08 +0000
Message-ID: <257353.rc1337022765@nixpkgs.nixlore.dev>
In-Reply-To: <257353.patch.f579e8851414@nixpkgs.nixlore.dev>
References: <257353@nixpkgs.nixlore.dev> <257353.patch.f579e8851414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257353#discussion_r1337022765
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -2,40 +2,15 @@
> [...]
> -      with open("${cfg.peeringdbApiKeyFile}", "r") as file:
> -        PEERINGDB_API_KEY = file.readline()
> -    '' + ''
>  
> -      ${cfg.extraConfig}
> -    '';
> +  pythonFmt = pkgs.formats.pythonVars {};
> +  settingsFile = pythonFmt.generate "netbox-settings.py" cfg.settings;

I see what happened here :PPP
