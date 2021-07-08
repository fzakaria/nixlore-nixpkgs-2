From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Thu, 08 Jul 2021 22:01:21 +0000
Message-ID: <124506.rc666545517@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r666545517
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

I'm not convinced this systemd structure is the right approach here.

- There's no proper supervision of unresponsive daemons. 
- Starting daemons must happen in a particular order, specifically zebra must be started first
- Restarting requires careful separation of daemons into phases.

Upstream frr comes with a systemd unit that simply runs watchfrr, handling all of those above points.
