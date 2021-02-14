From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Sun, 14 Feb 2021 15:10:10 +0000
Message-ID: <113100.rc575822071@nixpkgs.nixlore.dev>
In-Reply-To: <113100.rc575815082@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev> <113100.rc575815082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#discussion_r575822071
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -314,6 +314,14 @@ in
> [...]
>  
> +    systemd.tmpfiles.rules = (if groupAccessAvailable then [
> +      "d '${cfg.dataDir}' 0750 postgres postgres - -"
> +      "z '${cfg.dataDir}' 0750 postgres postgres - -"
> +    ] else [
> +      "d '${cfg.dataDir}' 0700 postgres postgres - -"
> +      "z '${cfg.dataDir}' 0700 postgres postgres - -"
> +    ]);

Ok. Removed `systemd.tmpfiles.rules`.
In the mysql module in rules `systemd.tmpfiles.rules` i did not notice mistakes in work.
