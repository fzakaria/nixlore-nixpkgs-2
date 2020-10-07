From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: add option `environmentFile` for injecting secrets
Date: Wed, 07 Oct 2020 11:28:58 +0000
Message-ID: <99934.rc500937354@nixpkgs.nixlore.dev>
In-Reply-To: <99934.rc500910762@nixpkgs.nixlore.dev>
References: <99934@nixpkgs.nixlore.dev> <99934.rc500910762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99934#discussion_r500937354
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -256,14 +284,23 @@ in
> [...]
> +        Type = if forking then "forking" else "simple";
> +        PIDFile = mkIf forking "/run/murmur/murmurd.pid";
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = "${pkgs.murmur}/bin/murmurd -ini /run/murmur/murmurd.ini";
> +        Restart = "always";
> +        RuntimeDirectory = "murmur";
> +        RuntimeDirectoryMode = "0750";
> +        SupplementaryGroups = [ "keys" ];

thanks for pointing this out, it's not related and shouldn't be there!
