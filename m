From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 01:00:58 +0000
Message-ID: <246253.rc1278654449@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1278654449
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +          # Restart = "always";
> +          # RestartSec = "5s";
> +          # TODO(@connorbaker): What is DynamicUser?
> +          # DynamicUser = true;
> +          ExecStart = lib.concatStringsSep " \\\n  " (
> +            [
> +              "${lib.getBin pkgs.dcgm}/bin/nv-hostengine"

Perhaps the `cfg.package` (which defaults to `pkgs.dcgm`) would be better? No strong opinion from me.
