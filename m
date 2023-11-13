From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 04:26:51 +0000
Message-ID: <233648.rc1390614469@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390614469
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "slskd";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        StateDirectory = "slskd";
> +        ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
> +        Restart = "on-failure";
> +        ReadOnlyPaths = map (d: builtins.elemAt (builtins.split "[^/]*(/.+)" d) 1) cfg.settings.shares.directories;

Missing `ReadWritePaths` for downloads and incomplete folders, e.g.:
```nix
ReadWritePaths =
  (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete) ++
  (lib.optional (cfg.settings.directories.downloads != null) cfg.settings.directories.downloads);
```
