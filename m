From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Mon, 07 Jun 2021 12:34:47 +0000
Message-ID: <124506.rc646545435@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r646545435
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +              serviceConfig = {
> +                Type = "forking";
> +                PIDFile = "/run/frr/${daemon}.pid";
> +                ExecStart = "@${pkgs.frr}/libexec/frr/${daemon} ${daemon} -d -f ${configFile service}"
> +                  + optionalString (scfg.vtyListenAddress != "") " -A ${scfg.vtyListenAddress}"
> +                  + optionalString (scfg.vtyListenPort != null) " -P ${toString scfg.vtyListenPort}";
> +                ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +                Restart = "on-abort";

```suggestion
                Restart = "on-abnormal";
```

The upstream systemd unit uses that.

https://github.com/FRRouting/frr/blob/6f8a5e6157a88e42d2afd617832c8c3020f6df7e/tools/frr.service.in

There is probably more in there, that can and should be reused.
