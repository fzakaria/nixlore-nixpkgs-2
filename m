From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 03 Dec 2020 12:00:42 +0000
Message-ID: <105739.rc535163815@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r535163815
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,129 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json -config=/etc/nomad-addrs.json";
> +        User = optionalString cfg.dropPrivileges "nomad";
> +        Restart = "on-failure";
> +      };
> +
> +      path = with pkgs; [ iproute gnugrep gawk ] ++ cfg.package;
> +      preStart = ''

This works? How are permissions granted in the case this doesn't run as `root`?
