From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:16:12 +0000
Message-ID: <238777.rc1237264317@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235598227@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235598227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237264317
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,132 @@
> [...]
> +            patch = "${cfg.package}/addon/linux_esdm_es/0002-ESDM-interrupt-entropy-source-hooks_6.4.patch";
> +          }
> +        ];
> +      })
> +      (lib.mkIf cfg.kernelEnable {
> +        boot.extraModulePackages = [ config.boot.kernelPackages.esdm_es.out ];
> +        boot.extraModprobeConfig = ''
> +          options esdm_es esdm_hash_name=sha3-512

The esdm_hash_name is made configurable in commit: 1f5bc3d821bf1d1d80b654a2eb29080335f7d6be.
