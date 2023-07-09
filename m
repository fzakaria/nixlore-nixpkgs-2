From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 09 Jul 2023 15:39:47 +0000
Message-ID: <242084.rc1257503362@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1257503362
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,9 +207,41 @@ in
> [...]
> +         description = lib.mdDoc "Script to run after backup";
> +      };
> +    };
> +
>    };
>  
> -  config = mkIf cfg.enable {
> +  config = mkMerge [(mkIf cfg.enable {

```suggestion
  config = mkIf cfg.enable (mkMerge [ {
```
