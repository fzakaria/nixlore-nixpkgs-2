From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 21:16:22 +0000
Message-ID: <185039.rc937145447@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937090571@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937090571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937145447
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,249 @@
> [...]
> +          (mkIf (cfg.postgresqlDataDir == "/var/lib/postgresql/${postgresql.psqlSchema}" && cfg.dataDir == "/var/lib/patroni") {
> +            StateDirectory = "patroni patroni/raft postgresql postgresql/${postgresql.psqlSchema}";
> +            StateDirectoryMode = "0750";
> +          })
> +          (mkIf (cfg.watchdog) {
> +            ExecStartPre = "+" + pkgs.writeShellScript "configure-watchdog.sh" ''
> +              ${pkgs.kmod}/bin/modprobe softdog
> +              ${pkgs.coreutils}/bin/chown postgres /dev/watchdog

not sure what the best course of action would be here. maybe split the option in two, one for *using* the watchdog and for setting up the software watchdog device. a note on how to configure a pre-existing watchdog for use with this service could also be helpful.
