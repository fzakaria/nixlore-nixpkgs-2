From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 00:27:06 +0000
Message-ID: <235419.rc1215033913@nixpkgs.nixlore.dev>
In-Reply-To: <235419.rc1214231588@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.rc1214231588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1215033913
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-server.nix b/nixos/modules/services/networking/frp-server.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc."frps.ini".source = settingsFormat.generate "frps.ini" cfg.settings;
> +    };
> +    systemd.services = {
> +      frp-server = {
> +        wants = [ "network.target" ];

Are you referring to this section?
```
Note the distinction between this unit and network.target. This unit is an active unit (i.e. pulled in by the consumer rather than the provider of this functionality) and pulls in a service which
           possibly adds substantial delays to further execution. In contrast, network.target is a passive unit (i.e. pulled in by the provider of the functionality, rather than the consumer) that usually
           does not delay execution much. Usually, network.target is part of the boot of most systems, while network-online.target is not, except when at least one unit requires it. Also see Running
           Services After the Network Is Up[1] for more information.
```
