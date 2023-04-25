From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Tue, 25 Apr 2023 18:57:17 +0000
Message-ID: <227916.rc1176914600@nixpkgs.nixlore.dev>
In-Reply-To: <227916.patch.87ccd1a47b95@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.patch.87ccd1a47b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1176914600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -0,0 +1,121 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}";
> +        StateDirectory = "lldap";
> +        WorkingDirectory = "%S/lldap";
> +        User = "lldap";
> +        Group = "lldap";
> +        DynamicUser = true;

DynamicUser does not work well with EnvironmentFile
