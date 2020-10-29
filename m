From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Thu, 29 Oct 2020 21:26:17 +0000
Message-ID: <101852.rc514577556@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.875e1f08538a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r514577556
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/wmderland.nix b/nixos/modules/services/x11/window-managers/wmderland.nix
> @@ -0,0 +1,40 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.xserver.windowManager.session = singleton {
> +      name = "wmderland";
> +      start = ''
> +        ${pkgs.wmderland}/bin/wmderland &
> +        waitPID=$!
> +      '';
> +    };

I think the DM would benefit from being able to start it with extra commands:
https://github.com/NixOS/nixpkgs/blob/e57cbfc0484759d741d8f11708ca0c78867adcf9/nixos/modules/services/x11/window-managers/i3.nix#L22-L28

```suggestion
    services.xserver.windowManager.session = singleton {
      name = "wmderland";
      start = ''
        ${cfg.extraSessionCommands}
 
        ${pkgs.wmderland}/bin/wmderland &
        waitPID=$!
      '';
    };
```
