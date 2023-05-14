From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Sun, 14 May 2023 20:34:25 +0000
Message-ID: <231435.rc1193205312@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193204825@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193204825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193205312
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,211 @@
> [...]
> +            --server-data-dir=${cfg.server-data-dir} \
> +          '' + optionalString (cfg.extensions-dir != null) ''
> +            --extensions-dir=${cfg.extensions-dir} \
> +          '' + optionalString (cfg.connection-token != null) ''
> +            --connection-token=${cfg.connection-token} \
> +          '' + optionalString (cfg.connection-token-file != null) ''
> +            --connection-token-file=${cfg.connection-token-file} \
> +          '' + lib.escapeShellArgs cfg.extraArguments;

I agree, but I think those are the most important. I don't think we should change that.
