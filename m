From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Tue, 28 Jul 2020 00:59:55 +0000
Message-ID: <93836.rc461255558@nixpkgs.nixlore.dev>
In-Reply-To: <93836.rc460573901@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.rc460573901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r461255558
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +        after    = [ "network.target" ];
> +        serviceConfig = {
> +          User = "root";
> +          ExecStart = ''${pkgs.teleport}/bin/teleport start ${cmdlineArgs}'';
> +          ExecStop = ''/run/current-system/sw/bin/kill -HUP $MAINPID'';
> +          PIDFile = "/var/run/teleport.pid";
> +          Restart  = "on-failure";
> +          WorkingDirectory = "${cfg.dataDir}";

Ah apologies, the UI is a bit different coming from phabricator. Looks like the whole block is highlighted to me, rather then just the specific line.
