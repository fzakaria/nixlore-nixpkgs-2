From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Sat, 01 Apr 2023 21:29:27 +0000
Message-ID: <184586.rc1155180008@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1155180008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,377 @@
> [...]
> +          ReadWritePaths = [ cfg.dataDir ];
> +          LimitNOFILE = 8192; # taken from upstream
> +          KillMode = "mixed";
> +          ExecStart = "${cfg.package}/bin/sftpgo serve ${utils.escapeSystemdExecArgs cfg.extraArgs}";
> +          ExecReload = "${pkgs.util-linux}/bin/kill -s HUP $MAINPID";
> +
> +          # Service hardening
> +          CapabilityBoundingSet = optional hasPrivilegedPorts "CAP_NET_BIND_SERVICE";

We can simplify this a lot by just always allowing this, not like it is a high security risk.
