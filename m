From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 04 Aug 2022 15:24:01 +0000
Message-ID: <184973.rc937927760@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r937927760
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,98 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd = {
> +      services.go-autoconfig = {
> +        wantedBy = [ "multi-user.target" ];
> +        description = "IMAP/SMTP autodiscover server";
> +        after = [ "network.target" ];
> +        restartTriggers = [ configFile ];

`configFile` will be a store path, so this is pretty much implied by being used elsewhere in the service definition. restart triggers are mostly necessary when the referenced file is somewhere in `/etc` or doesn't change its path on system rebuilds for other reasons
