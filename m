From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:56:47 +0000
Message-ID: <115590.rc590713427@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.39b5040a4b2d@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.39b5040a4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590713427
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/initiator.nix b/nixos/modules/services/networking/iscsi/initiator.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    systemd.services."iscsi" = mkIf cfg.enableAutoLoginOut {
> +      wantedBy = [ "remote-fs.target" ];
> +      serviceConfig.ExecStartPre = mkIf (cfg.discoverPortal != null) "${cfg.package}/bin/iscsiadm --mode discoverydb --type sendtargets --portal ${cfg.discoverPortal} --discover";
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];
> +    boot.kernelModules = [ "iscsi_tcp" ]; # TODO

Hm. I think I put a todo there, because you might want to load different modules, if you're using a different iscsi transport, e.g. iSer over RDMA. We can probably just remove this todo.
