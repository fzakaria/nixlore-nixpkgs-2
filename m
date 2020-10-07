From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: add option `environmentFile` for injecting secrets
Date: Wed, 07 Oct 2020 11:32:24 +0000
Message-ID: <99934.rc500939213@nixpkgs.nixlore.dev>
In-Reply-To: <99934.patch.533560de5ba1@nixpkgs.nixlore.dev>
References: <99934@nixpkgs.nixlore.dev> <99934.patch.533560de5ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99934#discussion_r500939213
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -256,14 +284,22 @@ in
> [...]
> -        ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile}";
> +        Type = if forking then "forking" else "simple";
> +        PIDFile = mkIf forking "/run/murmur/murmurd.pid";
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = "${pkgs.murmur}/bin/murmurd -ini /run/murmur/murmurd.ini";
> +        Restart = "always";
> +        RuntimeDirectory = "murmur";
> +        RuntimeDirectoryMode = "0750";

I don't think this is necessary? EDIT: yes it is, default is 0755. Should probably be 0700.
