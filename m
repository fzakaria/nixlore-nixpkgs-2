From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 10 Dec 2020 22:17:19 +0000
Message-ID: <105739.rc540537897@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc540252883@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc540252883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r540537897
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      restartTriggers = [ environment.etc."nomad.json".source ];
> +
> +      serviceConfig = {
> +        DynamicUser = cfg.dropPrivileges;
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json";

Ideally the `switch-to-configuration.pl` script will automatically handle the for you...

ping @flokli to discuss this over winter break.
