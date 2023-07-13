From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 11:07:20 +0000
Message-ID: <243244.rc1262402179@nixpkgs.nixlore.dev>
In-Reply-To: <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262402179
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +        ProtectProc = "invisible";
> +        ProtectSystem = "full";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];

should we have a `        ReadWritePaths = "${cfg.settings.directory}";`
