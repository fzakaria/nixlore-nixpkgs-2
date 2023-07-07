From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 07 Jul 2023 15:39:17 +0000
Message-ID: <242084.rc1256023679@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1256023679
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,9 +207,41 @@ in
> [...]
> +
> +    backup = {
> +
> +      enable = mkEnableOption (lib.mdDoc "Paperless backups");
> +
> +      directory = mkOption {
> +        type = types.str;
> +        default = cfg.dataDir + "/backup";

For this to work (also noted by one of the CI scripts), you also need to set a `defaultText` attribute
