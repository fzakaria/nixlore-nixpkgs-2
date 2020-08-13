From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 19:48:30 +0000
Message-ID: <94234.rc470206954@nixpkgs.nixlore.dev>
In-Reply-To: <94234.patch.dbb21f63215a@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.patch.dbb21f63215a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470206954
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

Last time I played with this, I opened 3 issues:

 - https://github.com/FreeSpacenav/spacenavd/issues/8
   This allows specifying a custom config file. We currently don't seem to configure anything?
 - https://github.com/FreeSpacenav/spacenavd/issues/9
  This introduces `-l syslog`, which we should probably set, to properly capture log output
 - https://github.com/FreeSpacenav/spacenavd/issues/10
  The `spnav.sock` socket currently is hardcoded, and I'm not sure about its permissions. Did you verify this works?
