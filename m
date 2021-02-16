From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Tue, 16 Feb 2021 04:11:34 +0000
Message-ID: <112682.rc576537594@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc576366478@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc576366478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576537594
X-GitHub-Login: aanderse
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

Thanks for your response. Maybe we start including `util-linux` in path for services which utilize `kill` in the `ExecReload` too... as a random example.
