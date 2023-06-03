From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 00:35:05 +0000
Message-ID: <235419.rc1215038370@nixpkgs.nixlore.dev>
In-Reply-To: <235419.rc1214216559@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.rc1214216559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1215038370
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> [...]
> +          DynamicUser = true;
> +          Type = "simple";
> +          Restart = "on-failure";
> +          RestartSec = 15;
> +          ExecStart = "${cfg.package}/bin/frpc -c /etc/frpc.ini";
> +          CapabilityBoundingSet = "";
> +          NoNewPrivileges = true;
> +          ProtectSystem = "strict";

you mean frp-client and frp-server? In that case they need the diffrent options to work properly
