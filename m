From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 27 Jul 2020 14:57:32 +0000
Message-ID: <93836.rc460953453@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460574469@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460574469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r460953453
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        after    = [ "network.target" ];
> +        serviceConfig = {
> +          User = "root";
> +          ExecStart = ''${pkgs.teleport}/bin/teleport start ${cmdlineArgs}'';
> +          ExecStop = ''/run/current-system/sw/bin/kill -HUP $MAINPID'';
> +          PIDFile = "/var/run/teleport.pid";
> +          Restart  = "on-failure";

Noted.
