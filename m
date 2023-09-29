From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Fri, 29 Sep 2023 17:25:16 +0000
Message-ID: <247343.rc1341633918@nixpkgs.nixlore.dev>
In-Reply-To: <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1341633918
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -10,6 +10,21 @@ let
>    settingsFormat = pkgs.formats.json { };
>    cleanedConfig = converge (filterAttrsRecursive (_: v: v != null && v != {})) cfg.settings;
>  
> +  isUnixGui = (builtins.match "^/.*" cfg.guiAddress) != null;

I think it would be faster/more efficient if this was:
```
isUnixGui = (builtins.substring 0 1 cfg.guiAddress) == "/";
```
