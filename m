From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 21 May 2021 19:23:55 +0000
Message-ID: <123834.rc637171298@nixpkgs.nixlore.dev>
In-Reply-To: <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r637171298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -69,6 +70,17 @@ in
>        type = types.package;
>        description = "Minio package to use.";
>      };
> +
> +    extraConfig = mkOption {
> +        type = types.attrsOf types.str;
> +        default = {};
> +        example = { MINIO_ROOT_USER = "minio"; };

Not the best example seeing as it would be entirely redundant to add this here... Do we actually need this `extraConfig` option? If it isn't common to need I would suggest letting the sysadmin directly reference `systemd.services.minio.environment` instead. You could even mention in the documentation :man_shrugging:
