From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Mon, 17 Oct 2022 23:03:50 +0000
Message-ID: <190181.rc997577885@nixpkgs.nixlore.dev>
In-Reply-To: <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r997577885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -0,0 +1,84 @@
> [...]
> +      export GARAGE_CONFIG_FILE="${configFile}"
> +      exec ${cfg.package}/bin/garage "$@"
> +    '') ]; # For administration
> +
> +    systemd.services.garage = {
> +      description = "Garage Object Storage (S3 compatible)";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

```suggestion
      after = [ "network.target" "network-online.target" ];
      wants = [ "network.target" "network-online.target" ];
```
