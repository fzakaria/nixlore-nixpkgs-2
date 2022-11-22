From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 22 Nov 2022 14:59:38 +0000
Message-ID: <201562.rc1029440098@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1190134801@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1190134801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1029440098
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      example = {
> +        config_refresh = "10";
> +      };
> +      type = with types; submodule {
> +        freeformType = attrsOf str;
> +        options = {
> +          database_path = mkOption {
> +            default = "/var/osquery/osquery.db";

Nit: should these be `default = lib.mkDefault "/var/..."`? This will let users override them.
