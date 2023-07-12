From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:48:47 +0000
Message-ID: <243050.rc1261061306@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261061306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +      configureNginx = lib.mkOption {
> +        description = lib.mdDoc "Configure nginx as a reverse proxy for LibreTranslate.";
> +        type = lib.types.bool;
> +        default = false;
> +      };
> +      extraArgs = lib.mkOption {
> +        description = lib.mdDoc "Extra arguments passed to the LibreTranslate.";
> +        type = lib.types.listOf lib.types.str;

```suggestion
        type = with lib.types; listOf str;
```
we can shorten this a bit
