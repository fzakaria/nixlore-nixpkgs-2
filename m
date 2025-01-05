From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 05 Jan 2025 06:32:17 +0000
Message-ID: <242084.rc1903205787@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1903157461@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1903157461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903205787
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,60 @@ in
> [...]
> +    exporter = {
> +
> +      enable = lib.mkEnableOption "regular automatic document exports";
> +
> +      directory = lib.mkOption {
> +        type = lib.types.str;
> +        default = cfg.dataDir + "/exports";
> +        defaultText = "\${dataDir}/exports";

I think I didn't think about this much and might have caused by the original thought that this is doing backup(s) and not export(s) ... happy to adjust this.
