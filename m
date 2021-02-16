From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Tue, 16 Feb 2021 12:22:42 +0000
Message-ID: <112682.rc576782652@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc576366478@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc576366478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576782652
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +    systemd.services.uptermd = {
> +      description = "Upterm Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.upterm}/bin/uptermd --ssh-addr ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}";

> Thanks for your response. Maybe we start including `util-linux` in path for services which utilize `kill` in the `ExecReload` too... as a random example.

That might be good but we should be careful here not to have a list of 20 dependencies of which nobody knows why they are in there. Commenting on the attributes becomes more important this way.
