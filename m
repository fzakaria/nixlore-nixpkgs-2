From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: Add dataDir to service
Date: Sat, 25 Dec 2021 04:40:31 +0000
Message-ID: <152043.rc775106507@nixpkgs.nixlore.dev>
In-Reply-To: <152043.rc775093777@nixpkgs.nixlore.dev>
References: <152043@nixpkgs.nixlore.dev> <152043.rc775093777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152043#discussion_r775106507
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -48,16 +56,16 @@ in
>        serviceConfig = {
>          User = cfg.user;
>          Group = "duplicati";
> -        StateDirectory = "duplicati";
> -        ExecStart = "${pkgs.duplicati}/bin/duplicati-server --webservice-interface=${cfg.interface} --webservice-port=${toString cfg.port} --server-datafolder=/var/lib/duplicati";
> +        StateDirectory = cfg.dataDir;

Looks like you copied the `description` into the `port` option instead of the `dataDir` option.
