From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-node-exporter: Add textfile directory option
Date: Tue, 05 Sep 2023 06:42:51 +0000
Message-ID: <253308.rc1315438431@nixpkgs.nixlore.dev>
In-Reply-To: <253308.patch.5cb7643308ea@nixpkgs.nixlore.dev>
References: <253308@nixpkgs.nixlore.dev> <253308.patch.5cb7643308ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253308#discussion_r1315438431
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

Why not create the directory automatically? Are users supposed to `mkdir` manually or configure a `systemd.tmpfiles.rules`?
