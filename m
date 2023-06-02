From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Fri, 02 Jun 2023 10:46:42 +0000
Message-ID: <235419.rc1214216559@nixpkgs.nixlore.dev>
In-Reply-To: <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1214216559
X-GitHub-Login: jian-lin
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

These hardening options scattered in two files are a bit frowned upon to me.
