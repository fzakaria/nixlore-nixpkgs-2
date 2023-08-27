From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: add package and enableKepubify options
Date: Sun, 27 Aug 2023 03:55:41 +0000
Message-ID: <251597.rc1306594952@nixpkgs.nixlore.dev>
In-Reply-To: <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
References: <251597@nixpkgs.nixlore.dev> <251597.patch.2c622185a7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251597#discussion_r1306594952
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -10,6 +10,13 @@ in
> [...]
>        enable = mkEnableOption (lib.mdDoc "Calibre-Web");
>  
> +      package = mkOption {
> +        description = lib.mdDoc "Calibre-Web package to use";
> +        default = pkgs.calibre-web;
> +        defaultText = lib.literalExpression "pkgs.calibre-web";
> +        type = types.package;
> +      };

```suggestion
      package = lib.mkPackageOptionMD pkgs "calibre-web" { };
```
