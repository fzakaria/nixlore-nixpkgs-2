From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Tue, 16 Nov 2021 21:32:20 +0000
Message-ID: <131416.rc750678525@nixpkgs.nixlore.dev>
In-Reply-To: <131416.rc750645685@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev> <131416.rc750645685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#discussion_r750678525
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

i've added a workaround and a fixme to that line for now but to fix it properly we need to move declaring the systemd service to a separate mkIf
