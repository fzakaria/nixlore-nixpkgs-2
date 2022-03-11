From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguard-exporter: add service
Date: Fri, 11 Mar 2022 17:25:05 +0000
Message-ID: <163676.rc824923504@nixpkgs.nixlore.dev>
In-Reply-To: <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
References: <163676@nixpkgs.nixlore.dev> <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163676#discussion_r824923504
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
> @@ -0,0 +1,118 @@
> [...]
> +      after = [ "network.target" ];
> +      serviceConfig = let
> +        args = lib.concatStringsSep " " ([
> +          "-interval ${cfg.interval}"
> +          "-adguard_protocol ${cfg.protocol}"
> +          "-adguard_hostname ${cfg.hostname}"
> +          "-adguard_username ${cfg.username}"
> +          "-adguard_password ${cfg.passwordFile}"

this will likely not do what you want if `passwordFile` contains spaces or other systemd metacharacters. currently the best approach is to not use use `ExecStart`, but a `script` that `exec`s the binary with arguments processed by `escapeShellArgs`.
