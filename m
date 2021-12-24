From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Fri, 24 Dec 2021 13:41:07 +0000
Message-ID: <124506.rc775017848@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc666545517@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc666545517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r775017848
X-GitHub-Login: mweinelt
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

> There's no proper supervision of unresponsive daemons.

What does frr do in that case? I don't grok how `watchfrr` recognizes unresponsive daemons.

> Starting daemons must happen in a particular order, specifically zebra must be started first

That's easy, we let everything run after zebra. But I'm not sure what to do about all the other daemons. The dependencies are a list, not a tree. https://github.com/FRRouting/frr/blob/5af4491693676f7c52aeed3a981e6621a3a8bba4/tools/frrcommon.sh.in#L34-L38

> Restarting requires careful separation of daemons into phases.

Restarting with NixOS will be tough, since on a rebuild switch nixos will call `systemctl restart zebra.service ospfd.service bgpd.service` and systemd will not care about ordering. No idea how to resolve this.
