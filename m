From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:49:16 +0000
Message-ID: <243050.rc1261061998@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261061998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        default = false;
> +        example = true;
> +      };
> +      domain = lib.mkOption {
> +        description = lib.mdDoc "The domain serving your LibreTranslate instance. Required for configure nginx as a reverse proxy.";
> +        type = lib.types.str;
> +        default = "";
> +        example = "libretranslate.example.com";

```suggestion
        type = lib.types.str;
        default = "";
        example = "libretranslate.example.com";
        description = lib.mdDoc ''
          The domain serving your LibreTranslate instance.
          Required for configure nginx as a reverse proxy.
        '';
```
I would normally format options like this
