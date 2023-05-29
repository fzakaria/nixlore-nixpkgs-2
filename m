From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dk: init at 1.9
Date: Mon, 29 May 2023 11:25:34 +0000
Message-ID: <234680.rc1209217245@nixpkgs.nixlore.dev>
In-Reply-To: <234680.rc1208811895@nixpkgs.nixlore.dev>
References: <234680@nixpkgs.nixlore.dev> <234680.rc1208811895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1209217245
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dk.nix b/nixos/modules/services/x11/window-managers/dk.nix
> @@ -0,0 +1,36 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.xserver.windowManager.session = singleton {
> +      name  = "dk";
> +      start = ''
> +        export _JAVA_AWT_WM_NONREPARENTING=1

I think same as with bspwm
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/bspwm.nix#L60
