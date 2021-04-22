From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Thu, 22 Apr 2021 17:17:00 +0000
Message-ID: <119904.rc618597302@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.9cde9f14bd86@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.9cde9f14bd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r618597302
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
> @@ -47,18 +47,33 @@ let cfg = config.services.drbd; in
> [...]
>        wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = "yes";
> +      };
> +      preStart = ''
> +        # Check the configuration file for syntax errors
> +        ${pkgs.drbd-utils}/bin/drbdadm sh-nop

Would `drbdadm` allow us to run this inside the sandbox and present build time errors?
