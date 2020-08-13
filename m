From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 13 Aug 2020 21:43:06 +0000
Message-ID: <94234.rc470265861@nixpkgs.nixlore.dev>
In-Reply-To: <94234.rc470206954@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.rc470206954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r470265861
X-GitHub-Login: KoviRobi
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

The spacenav daemon needs to be root -- though you do need write permissions to the /etc/spnav.conf, which currently I think requires a chown.

Also, because my brain is a vegetable today, I forgot your first point, the OP did say they tried to get their patch accepted upstream, not sure if they have heard anything back from them.

I'll have a think about the config file, what I meant though is that it might not be applicable to be captured by nix, as the user might want to change it too often/faster than recompiling the system/with the gui rather than just picking values.

I'll try and remember to look at this in a couple of days when I am more functional, thanks for taking a look at this PR though!
