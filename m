From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: Add dataDir to service
Date: Sat, 25 Dec 2021 00:54:18 +0000
Message-ID: <152043.rc775093777@nixpkgs.nixlore.dev>
In-Reply-To: <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
References: <152043@nixpkgs.nixlore.dev> <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152043#discussion_r775093777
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

There are a few problems here:
- `StateDirectory` doesn't take absolute paths, only directories relative to `/var/lib`.
- Both `StateDirectory` and `createHome` are set (they both are trying to do the same thing here).
- `createHome` is a [bad way to provision data/state directories](https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827) - I would *assume* even more problematic than most services for software like `duplicati`.

What do you think about replacing your first commit with [this](https://github.com/NixOS/nixpkgs/commit/0998439107f9195c70a45ce7a72da1d7464601d0)?
