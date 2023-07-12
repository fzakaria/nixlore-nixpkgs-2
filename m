From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 12 Jul 2023 15:47:26 +0000
Message-ID: <201562.rc1261378877@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256481324@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256481324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1261378877
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,114 @@
> [...]
> +              # Systemd sytem unit LogsDirectory starts with /var/log/.
> +              type = pathWithPrefix logsDirectoryPrefix;
> +            };
> +            pidfile = mkOption {
> +              default = "/run/osquery/osqueryd.pid";
> +              description = mdDoc "Path used for pid file.";
> +              type = types.path;
> +            };

It is now a readonly option.
