From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Thu, 04 Aug 2022 05:25:02 +0000
Message-ID: <185039.rc937359126@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937090571@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937090571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937359126
X-GitHub-Login: phfroidmont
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

I dont know how you would configure a pre-existing watchdog, Patroni [documentation](https://patroni.readthedocs.io/en/latest/watchdog.html#setting-up-software-watchdog-on-linux) doesn't explain that.
The documentation also states that *"watchdogs are only supported using Linux watchdog device interface"* so a single option to either use it or not seems fine.
It is also the first time I'm exposed to the concept of a watchdog so I'm not really qualified to give advice here.
