From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-node-exporter: Add textfile directory option
Date: Tue, 05 Sep 2023 06:44:50 +0000
Message-ID: <253308.rc1315440128@nixpkgs.nixlore.dev>
In-Reply-To: <253308.rc1315438431@nixpkgs.nixlore.dev>
References: <253308@nixpkgs.nixlore.dev> <253308.rc1315438431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253308#discussion_r1315440128
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
> @@ -26,17 +26,29 @@ in
> [...]
>        '';
>      };
> +    textfileDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/prometheus-node-exporter/textfile";
> +      description = lib.mdDoc ''
> +        Path that the textfile collector will read from, if it is not disabled.
> +        This directory will _not_ automatically be created.

Ok, I see that node-exporter doesn't have a state directory -- I assumed that the base directory (`/var/lib/prometheus-node-exporter`) existed already, but I was wrong.

How does node-exporter behave when given `--collector.textfile.directory ${cfg.textfileDir}"` by default and the directory doesn't exist? Any errors or warnings?
