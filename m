From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Fri, 04 Dec 2020 22:07:47 +0000
Message-ID: <100774.rc536411978@nixpkgs.nixlore.dev>
In-Reply-To: <100774.rc536409406@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.rc536409406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r536411978
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/startx.nix b/nixos/modules/services/x11/display-managers/startx.nix
> @@ -39,6 +39,14 @@ in
>        displayManager.lightdm.enable = lib.mkForce false;
>      };
>      systemd.services.display-manager.enable = false;
> +
> +    # Let Xorg use its default log location ($XDG_DATA_HOME/xorg/)
> +    services.xserver.logFile = mkDefault null;

I found this commit which originally set the `/dev/null` default: d84741a4bfb6. Is there a reason to change the default here?
