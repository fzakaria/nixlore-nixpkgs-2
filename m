From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 21:03:50 +0000
Message-ID: <94234.rc470247101@nixpkgs.nixlore.dev>
In-Reply-To: <94234.rc470206954@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.rc470206954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470247101
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.spacenavd = {
> +      description = "Space Navigator 3D mice driver";
> +      wantedBy = [ "multi-user.target" ];
> +      partOf = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -d";

Yeah, this could use some documentation, maybe the inputClassSection even a NixOS option.

Can you add some module documentation, like it's done with the nextcloud module?

> The config file is something which we could potentially capture with nix, but given it's got a gui configurator and it's very floating-point not easy to calculate you just have to try and see what works, we do definitely want to support that.

So you want to give this some cooking first?

> I did verify, it works (when it's launched as root, I couldn't make it work non root though :( )

GUI applications need to be launched as root? Or the spacenav daemon?
