From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garage: provide multiple versions to provide an upgrade path for future major releases
Date: Sun, 16 Oct 2022 10:30:55 +0000
Message-ID: <196195.rc996423269@nixpkgs.nixlore.dev>
In-Reply-To: <196195.rc996370545@nixpkgs.nixlore.dev>
References: <196195@nixpkgs.nixlore.dev> <196195.rc996370545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196195#discussion_r996423269
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -0,0 +1,85 @@
> [...]
> +      description = "Garage Object Storage (S3 compatible)";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/garage -c ${configFile} server";
> +
> +        StateDirectory = mkIf (hasPrefix "/var/lib/garage" cfg.settings.data_dir && hasPrefix "/var/lib/garage" cfg.settings.metadata_dir) "garage";

BTW, the PR about Garage per se is https://github.com/NixOS/nixpkgs/pull/190181 and this one is more about multiple versions & upgrade paths
