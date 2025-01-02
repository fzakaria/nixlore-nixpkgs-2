From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:08:32 +0000
Message-ID: <242084.rc1900913157@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900913157
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +    exporter = {
> +
> +      enable = lib.mkEnableOption "regular automatic document exports.";
> +
> +      directory = lib.mkOption {
> +        type = lib.types.str;
> +        default = cfg.dataDir + "/exports";
> +        description = lib.mdDoc "Directory to store exports.";

Nit: mdDoc is deprecated; it's the default now.

```suggestion
        description = "Directory to store exports.";
```
