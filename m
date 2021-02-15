From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 22:22:12 +0000
Message-ID: <112682.rc576451124@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc576366478@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc576366478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576451124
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

@andir - I'm embarrassed to ask, but is including the package is `path` the preferred way? I see it done explicitly like here, or the way you suggest... Any benefits I'm not thinking of?
