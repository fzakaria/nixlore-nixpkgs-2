From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 03 Dec 2020 17:39:04 +0000
Message-ID: <105739.rc535444085@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc535163815@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc535163815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r535444085
X-GitHub-Login: vikanezrimaya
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

I think this works because it's not trying to modify the IP configuration, rather it reads it. Reading works as non-root too.
