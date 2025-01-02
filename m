From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:08:20 +0000
Message-ID: <242084.rc1900912986@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900912986
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +    exporter = {
> +
> +      enable = lib.mkEnableOption "regular automatic document exports.";
> +
> +      directory = lib.mkOption {
> +        type = lib.types.str;
> +        default = cfg.dataDir + "/exports";

nit: This will eval with the default value of dataDir inserted. Perhaps add an explicit placeholder to make it clear to users that this depends on dataDir. 

```suggestion
        default = cfg.dataDir + "/exports";
        defaultText = "\${dataDir}/exports";
```
