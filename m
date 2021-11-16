From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Tue, 16 Nov 2021 21:06:38 +0000
Message-ID: <131416.rc750662013@nixpkgs.nixlore.dev>
In-Reply-To: <131416.rc750645685@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev> <131416.rc750645685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#discussion_r750662013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -591,8 +591,23 @@ in
> [...]
> +      let dmconf = cfg.displayManager;
> +          nodmUsed = !(dmconf.gdm.enable
> +                    || dmconf.sddm.enable
> +                    || dmconf.xpra.enable
> +                    || dmconf.lightdm.enable);
> +      in mkIf (nodmUsed) (mkDefault false);
> +
> +    # error: The option `services.xserver.displayManager.job.execCmd' is used but not defined.

seems that it is this https://github.com/NixOS/nixpkgs/blob/75b645529450fd4bac3b897dc1fab1701ade3465/nixos/modules/services/x11/xserver.nix#L705
