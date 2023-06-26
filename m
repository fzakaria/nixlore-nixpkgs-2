From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 13:27:19 +0000
Message-ID: <239916.rc1242193524@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242193524
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +          Group = cfg.group;
> +          ExecStart = "${cfg.package}/bin/transfer.sh --provider=${cfg.provider}";
> +          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        };
> +
> +        environment =
> +          let
> +            boolString = s: if s then "true" else "false";

This looks like a reimplementation of `lib.boolToString`.
