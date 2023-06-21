From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:17:34 +0000
Message-ID: <238777.rc1237266868@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237007428@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237007428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237266868
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +            " " # unset previous value defined in 'esdm-cuse-random.service.in'
> +            "${cfg.package}/bin/esdm-cuse-random -f -v 6"
> +          ];
> +        };
> +      })
> +
> +      (lib.mkIf cfg.cuseUrandomEnable {
> +        systemd.services."esdm-cuse-urandom".wantedBy = [ "basic.target" ];

We would want to start the services as soon as possible. The author of the esdm repository choose states this in the 4 original systemd configuration files the reason as follows:
(here is the comment in the esdm-server.service.in, but it is similar for the other 3)
> # The ESDM server does not depend on any other system
> # services. Furthermore, we want to start it as early as possible
> # in the boot cycle so that other services requiring
> # random numbers (like SSHD, TLS-based services) benefit from it
(see: https://github.com/smuellerDD/esdm/blob/master/frontends/server/esdm-server.service.in)
