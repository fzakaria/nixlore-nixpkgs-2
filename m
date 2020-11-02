From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Mon, 02 Nov 2020 18:48:25 +0000
Message-ID: <102512.rc516184908@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r516184908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,24 @@
> [...]
> +    boot.extraModulePackages = [ kernelPackages.decklink ];
> +
> +    # supporting service
> +    systemd.services."DecklinkVideoHelper" = {
> +      enable = true;
> +      after = [ "syslog.target" "local-fs.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      script = "${pkgs.blackmagicDesktopVideo}/bin/DesktopVideoHelper -n";

Can you put this in serviceConfig.ExecStart instead so it doesn't spawn a shell?
