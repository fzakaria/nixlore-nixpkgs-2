From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Tue, 16 Aug 2022 16:45:41 +0000
Message-ID: <185039.rc947019596@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc946895550@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc946895550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r947019596
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,268 @@
> [...]
> +            StateDirectory = "patroni patroni/raft postgresql postgresql/${cfg.postgresqlPackage.psqlSchema}";
> +            StateDirectoryMode = "0750";
> +          })
> +          (mkIf (cfg.softwareWatchdog) {
> +            ExecStartPre = "+" + pkgs.writeShellScript "configure-software-watchdog.sh" ''
> +              ${pkgs.kmod}/bin/modprobe softdog
> +              ${pkgs.coreutils}/bin/chown ${cfg.user} /dev/watchdog
> +            '';

I had a feeling it was wrong when writing it, thanks!
