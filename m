From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sun, 31 Jan 2021 02:03:54 +0000
Message-ID: <109393.rc567351227@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc567301696@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc567301696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567351227
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -103,6 +110,8 @@ After you finish configuration run 'sudo bee-get-addr'."
>        description = "Ethereum Swarm Bee daemon user";
>        home = cfg.settings.data-dir;
>        isSystemUser = true;
> +      extraGroups = optional config.services.bee-clef.enable
> +        config.services.bee-clef.group;

Yes.
