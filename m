From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Fri, 09 Jul 2021 13:32:35 +0000
Message-ID: <124506.rc666952049@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc666545517@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc666545517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r666952049
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,201 @@
> [...]
> +              serviceConfig = {
> +                Type = "forking";
> +                PIDFile = "/run/frr/${daemon}.pid";
> +                ExecStart = "@${pkgs.frr}/libexec/frr/${daemon} ${daemon} -d -f ${configFile service}"
> +                  + optionalString (scfg.vtyListenAddress != "") " -A ${scfg.vtyListenAddress}"
> +                  + optionalString (scfg.vtyListenPort != null) " -P ${toString scfg.vtyListenPort}";
> +                ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +                Restart = "on-abnormal";

Further, this systemd unit *must* reloadIfChanged, otherwise this tears down all routing protocol sessions, removes routes from RIB every time a config change is made, etc...
