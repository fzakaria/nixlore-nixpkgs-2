From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 22:11:01 +0000
Message-ID: <94234.rc470277089@nixpkgs.nixlore.dev>
In-Reply-To: <94234.rc470206954@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.rc470206954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470277089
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

Having to no clear separation between user-wanted config and "state/calibration data" would indeed be a problem - let's iterate on that at a later point :-)
