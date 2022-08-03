From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Wed, 03 Aug 2022 16:32:11 +0000
Message-ID: <184973.rc936908644@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r936908644
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,84 @@
> [...]
> +    systemd = {
> +      services.create_ap = {
> +        wantedBy = [ "multi-user.target" ];
> +        description = "Create AP Service";
> +        after = [ "network.target" ];
> +        restartTriggers = [ configFile ];
> +        serviceConfig = {
> +          ExecStart = "${pkgs.linux-wifi-hotspot}/bin/create_ap --config ${configFile}";

this looks *wrong*, did you commit an unfinished version based on another module?
