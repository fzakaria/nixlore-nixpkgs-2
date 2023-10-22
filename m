From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i3: add updateSessionEnvironment option
Date: Sun, 22 Oct 2023 17:20:37 +0000
Message-ID: <243834.rc1367940696@nixpkgs.nixlore.dev>
In-Reply-To: <243834.rc1265661583@nixpkgs.nixlore.dev>
References: <243834@nixpkgs.nixlore.dev> <243834.rc1265661583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243834#discussion_r1367940696
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
> @@ -4,6 +4,10 @@ with lib;
>  
>  let
>    cfg = config.services.xserver.windowManager.i3;
> +  updateSessionEnvironmentScript = ''
> +    systemctl --user import-environment PATH DISPLAY XAUTHORITY DESKTOP_SESSION XDG_CONFIG_DIRS XDG_DATA_DIRS XDG_RUNTIME_DIR XDG_SESSION_ID XDG_CONFIG_DIRS || true

Fixed the duplicate and added DBUS_SESSION_BUS_ADDRESS
