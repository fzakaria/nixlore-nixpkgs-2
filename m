From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 03:15:11 +0000
Message-ID: <123896.rc637345764@nixpkgs.nixlore.dev>
In-Reply-To: <123896.r666146475@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.r666146475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637345764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mjolnir.nix b/nixos/modules/services/misc/mjolnir.nix
> @@ -0,0 +1,438 @@
> [...]
> +      wants = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon.service" ];
> +      after = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = ''${pkgs.mjolnir}/bin/mjolnir'';
> +        ExecStartPre = mkIf (cfg.pantalaimon.enable) [
> +          # pantalaimon needs a few seconds to start ...

This comment makes me wonder if the `pantalaimon` service is properly configured or not... this can't cleanly be expressed via `systemd` dependencies?

To be clear I'm just double checking. I'm not familiar with the software and sometimes that is the case.
