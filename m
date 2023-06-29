From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Thu, 29 Jun 2023 13:25:45 +0000
Message-ID: <239803.rc1246618686@nixpkgs.nixlore.dev>
In-Reply-To: <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1246618686
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -301,6 +302,21 @@ in
> [...]
> +      assertion = cfg.scaphandre.enable -> (pkgs.stdenv.hostPlatform.isx86_64 == true);
> +      message = ''
> +        Only x86_64 host platform architecture is not supported.
> +      '';
> +    } {
> +      assertion = cfg.scaphandre.enable -> ((lib.kernel.whenHelpers pkgs.linux.version).whenOlder "5.11" true).condition == false;
> +      message = ''
> +        A kernel version newer than '5.11' is required. ${pkgs.linux.version}

This should explain that the assertion comes from `cfg.scaphandre.enable`.
