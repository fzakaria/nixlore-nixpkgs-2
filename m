From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add 'dataDir' option
Date: Sun, 17 Sep 2023 01:46:36 +0000
Message-ID: <246192.rc1328030267@nixpkgs.nixlore.dev>
In-Reply-To: <246192.patch.585f57868d3e@nixpkgs.nixlore.dev>
References: <246192@nixpkgs.nixlore.dev> <246192.patch.585f57868d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246192#discussion_r1328030267
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd.nix b/nixos/modules/services/networking/sabnzbd.nix
> @@ -26,10 +26,17 @@ in
> [...]
> -        default = "/var/lib/sabnzbd/sabnzbd.ini";
> +        default = "${cfg.dataDir}/sabnzbd.ini";
> +        defaultText = literalExpression ''"''${dataDir}/sabnzbd.ini"'';
>          description = lib.mdDoc "Path to config file.";
>        };
>  
> +      dataDir = mkOption {
> +        type = types.str;

```suggestion
        type = types.path;
```
